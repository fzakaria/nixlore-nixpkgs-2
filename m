From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cshatag: init at 2019-12-03
Date: Sat, 31 Oct 2020 17:46:50 +0000
Message-ID: <102102.c719965657@nixpkgs.nixlore.dev>
In-Reply-To: <102102@nixpkgs.nixlore.dev>
References: <102102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102102#issuecomment-719965657
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `attr` from the builds inputs, which I forgot to do earlier. This is needed to run the test suite but it's not working: the tests need user extended attributes which are not availalble in the Nix build sandbox.
