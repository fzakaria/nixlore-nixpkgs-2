From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark2014: fix incomplete install (#208830)
Date: Tue, 03 Jan 2023 13:07:05 +0000
Message-ID: <208851.c1369746959@nixpkgs.nixlore.dev>
In-Reply-To: <208851@nixpkgs.nixlore.dev>
References: <208851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208851#issuecomment-1369746959
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fully complete validation of **[SPARKNaCl](https://github.com/rod-chapman/SPARKNaCl)** with this patch and the environment given by the following incantation, no other work necessary: `nix-shell -I nixpkgs=$HOME/src/nixpkgs -p spark2014 -p gnat -p gprbuild -p z3 -p cvc4`

I think this is one of the best "direct and real" SPARK examples we can get our hands on to test this, while not being totally trivial. So I think this patch is quite correct or at least a major improvement.
