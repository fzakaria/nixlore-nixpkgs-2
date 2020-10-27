From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: B1 -> B2
Date: Tue, 27 Oct 2020 06:52:35 +0000
Message-ID: <101820.rc512451406@nixpkgs.nixlore.dev>
In-Reply-To: <101820.rc512449995@nixpkgs.nixlore.dev>
References: <101820@nixpkgs.nixlore.dev> <101820.rc512449995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101820#discussion_r512451406
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -41,9 +39,9 @@ stdenv.mkDerivation rec {
>        step required to move away from dual booting with other operating systems
>        for legacy programs that require high performance graphics.
>      '';
> -    homepage = "https://looking-glass.hostfission.com/";
> +    homepage = https://looking-glass.hostfission.com/;

Done.
