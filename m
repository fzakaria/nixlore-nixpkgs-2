From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 16.3.1 -> 16.3.2
Date: Sat, 09 Sep 2023 21:00:24 +0000
Message-ID: <254266.rc1320653462@nixpkgs.nixlore.dev>
In-Reply-To: <254266.rc1320619458@nixpkgs.nixlore.dev>
References: <254266@nixpkgs.nixlore.dev> <254266.rc1320619458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254266#discussion_r1320653462
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
> @@ -24,7 +24,7 @@ let
>        owner = "gitlab-org";
>        repo = "gitaly";
>        rev = "v${version}";
> -      sha256 = "sha256-Tc7JsGuTF+JK5SLmaQwVbmdSy/Wvm3VNoZqHTyZFd6k=";
> +      sha256 = "sha256-Q2wXoc4tLJvc0LwSct3cCswOqhUJSVVhoG/uFXeVOB4=";

nix-update only exchanges the value, but works with both `sha256` and `hash` and `hash` is the new one you are supposed to use now.
