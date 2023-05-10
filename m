From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Wed, 10 May 2023 14:03:25 +0000
Message-ID: <231062.rc1189962969@nixpkgs.nixlore.dev>
In-Reply-To: <231062.patch.f28bc28062c8@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev> <231062.patch.f28bc28062c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#discussion_r1189962969
X-GitHub-Login: SuperSandro2000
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

wxGTK32 should be buildInputs
