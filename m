From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cardinal: 22.11 -> 22.12
Date: Sat, 18 Feb 2023 23:19:56 +0000
Message-ID: <216673.rc1111123796@nixpkgs.nixlore.dev>
In-Reply-To: <216673.rc1111094882@nixpkgs.nixlore.dev>
References: <216673@nixpkgs.nixlore.dev> <216673.rc1111094882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216673#discussion_r1111123796
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cardinal/default.nix b/pkgs/applications/audio/cardinal/default.nix
> @@ -21,22 +25,26 @@
> [...]
>    '';
>  
> +  dontUseCmakeConfigure = true;
>    enableParallelBuilding = true;
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
> +    cmake

Thanks!
