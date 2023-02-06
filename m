From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pykms: rename systemd deprecated `MemoryLimit` to `MemoryMax` with option.
Date: Mon, 06 Feb 2023 11:18:43 +0000
Message-ID: <214868.rc1097250717@nixpkgs.nixlore.dev>
In-Reply-To: <214868.patch.0b426cd8e235@nixpkgs.nixlore.dev>
References: <214868@nixpkgs.nixlore.dev> <214868.patch.0b426cd8e235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214868#discussion_r1097250717
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pykms.nix b/nixos/modules/services/misc/pykms.nix
> @@ -11,6 +11,7 @@ in
>  
>    imports = [
>      (mkRemovedOptionModule [ "services" "pykms" "verbose" ] "Use services.pykms.logLevel instead")
> +    (mkRemovedOptionModule [ "services" "pykms" "MemoryLimit" ] [ "services" "pykms" "memoryMax" ])

`mkRenamedOptionModule`
