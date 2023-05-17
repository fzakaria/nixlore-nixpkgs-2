From: "Azd325" <Azd325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gex: 0.3.3 -> 0.3.8
Date: Wed, 17 May 2023 09:00:22 +0000
Message-ID: <225549.rc1196176203@nixpkgs.nixlore.dev>
In-Reply-To: <225549.rc1195884286@nixpkgs.nixlore.dev>
References: <225549@nixpkgs.nixlore.dev> <225549.rc1195884286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225549#discussion_r1196176203
X-GitHub-Login: Azd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
> @@ -2,25 +2,32 @@
>  , stdenv
>  , rustPlatform
>  , fetchFromGitHub
> +, pkg-config
> +, openssl
> +# libgit2-sys doesn't support libgit2 1.6 yet

Sounds fine to me. Changed.
