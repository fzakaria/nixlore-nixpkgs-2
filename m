From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Sat, 13 May 2023 18:39:58 +0000
Message-ID: <231062.rc1193024255@nixpkgs.nixlore.dev>
In-Reply-To: <231062.rc1189962969@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev> <231062.rc1189962969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#discussion_r1193024255
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -1,69 +1,108 @@
> [...]
> +  };
>  
>    nativeBuildInputs = [
>      extra-cmake-modules
>      pkg-config
>      makeWrapper
> +    cargo-make
> +    wxGTK32

Thanks! Good to know. I've added wxGTK to buildInputs and nativeBuildInputs.
