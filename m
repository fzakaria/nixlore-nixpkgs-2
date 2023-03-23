From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amdvlk
Date: Thu, 23 Mar 2023 08:10:25 +0000
Message-ID: <216294.c1480754912@nixpkgs.nixlore.dev>
In-Reply-To: <216294@nixpkgs.nixlore.dev>
References: <216294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216294#issuecomment-1480754912
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can’t say I know what the differences are but I can tell you that I
pulled the latest unstable into my `flake.lock` and when I ran
`nixos-rebuild switch` `amdvlk` tried to build, and then failed. If we
peek Hydra, we can see it’s failing up there too: https://hydra.nixos.org/build/213225424

--
toastal ไข่ดาว | https://toast.al
PGP: 7944 74B7 D236 DAB9 C9EF  E7F9 5CCE 6F14 66D4 7C9E
