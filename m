From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sat, 23 Sep 2023 23:18:49 +0000
Message-ID: <256946.rc1335078181@nixpkgs.nixlore.dev>
In-Reply-To: <256946.rc1335075060@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.rc1335075060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1335078181
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  version = "unstable-2022-05-28";
> +
> +  src = fetchFromGitHub {
> +    owner = "Jmgr";
> +    repo = "actiona";
> +    rev = "3f5a76424da1f8bc6b6225b6b8ac1e3d0c8c9c3d";
> +    hash = "sha256-+UH7sbesmDoBG+t85kgwtVm7y2rfMgDj/m8GaSWokvk=";
> +    fetchSubmodules = true; # mINI: single header-file helper for .ini file management

I guess this comment isn't really needed. It was put there just to signal what the only submodule used way (it was mINI)
