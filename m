From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wavebox: 10.114.26-2 -> 10.118.5-2
Date: Thu, 19 Oct 2023 21:35:43 +0000
Message-ID: <258429.rc1366150013@nixpkgs.nixlore.dev>
In-Reply-To: <258429.patch.93d7c04dac8a@nixpkgs.nixlore.dev>
References: <258429@nixpkgs.nixlore.dev> <258429.patch.93d7c04dac8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258429#discussion_r1366150013
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/update.sh b/pkgs/applications/networking/instant-messengers/wavebox/update.sh

You should be able to simplify this by using `nix-update`
Example https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/abcl/update.sh

More examples `fd --type f "update.sh" | xargs rg -C5 "nix-update"`
