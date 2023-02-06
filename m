From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pykms: rename systemd deprecated `MemoryLimit` to `MemoryMax` with option.
Date: Mon, 06 Feb 2023 11:18:57 +0000
Message-ID: <214868.rc1097250948@nixpkgs.nixlore.dev>
In-Reply-To: <214868.patch.0b426cd8e235@nixpkgs.nixlore.dev>
References: <214868@nixpkgs.nixlore.dev> <214868.patch.0b426cd8e235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214868#discussion_r1097250948
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pykms.nix b/nixos/modules/services/misc/pykms.nix
> @@ -39,7 +40,7 @@ in
>          description = lib.mdDoc "Whether the listening port should be opened automatically.";
>        };
>  
> -      memoryLimit = mkOption {
> +      memoryMax = mkOption {

The option itself does not have to be renamed.
