From: "JOOpdenhoevel" <JOOpdenhoevel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add extraPackages option
Date: Mon, 14 Jun 2021 18:21:14 +0000
Message-ID: <126759.rc651174898@nixpkgs.nixlore.dev>
In-Reply-To: <126759.rc650554951@nixpkgs.nixlore.dev>
References: <126759@nixpkgs.nixlore.dev> <126759.rc650554951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126759#discussion_r651174898
X-GitHub-Login: JOOpdenhoevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -555,6 +553,19 @@ in {
>              example = "--save-space";
>            };
>  
> +          extraPackages = mkOption {

I think `path` is better as this option appends packages to the `path` option of the systemd service.
