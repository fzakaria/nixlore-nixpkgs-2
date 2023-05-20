From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.fcitx5: unbreak, add rest of CJK
Date: Sat, 20 May 2023 10:46:50 +0000
Message-ID: <232890.rc1199595460@nixpkgs.nixlore.dev>
In-Reply-To: <232890.patch.3be52dc1db62@nixpkgs.nixlore.dev>
References: <232890@nixpkgs.nixlore.dev> <232890.patch.3be52dc1db62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232890#discussion_r1199595460
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fcitx5/default.nix b/nixos/tests/fcitx5/default.nix
> @@ -94,22 +94,33 @@ rec {
>              machine.sleep(1)
>  
>              ### Default wubi, enter 一下
> -            machine.send_chars("gggh")
> +            machine.send_chars("gggh ")

Why is a space needed here? For wubi, gggh can get the characters automatically because four codes are input and only one candidate for these code.
