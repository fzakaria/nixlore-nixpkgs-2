From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Tue, 23 May 2023 14:05:21 +0000
Message-ID: <233301.rc1202397998@nixpkgs.nixlore.dev>
In-Reply-To: <233301.patch.c4e48ded591c@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev> <233301.patch.c4e48ded591c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#discussion_r1202397998
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -256,29 +405,41 @@ in
> [...]
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [
> +      adisbladis
> +      atemu
> +      jwiegley
> +      lovek323
> +      matthewbauer
> +    ];

Would you like to add yourself?
