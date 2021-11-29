From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only first Python subtest failure is reported by nix-build
Date: Mon, 29 Nov 2021 21:32:39 +0000
Message-ID: <147558.c982042809@nixpkgs.nixlore.dev>
In-Reply-To: <147558@nixpkgs.nixlore.dev>
References: <147558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147558#issuecomment-982042809
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought you meant using `assert` exclusively, without using any subtest structure.

I think the reason you don't see a lot of `assert` is because we use specific methods that already do the throwing. That's about throwing though and the original question was about subtests, whether they should _catch_ and delay the test result.
