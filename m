From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 2.91 -> 3.15
Date: Fri, 15 Jul 2022 14:45:23 +0000
Message-ID: <181527.rc922237765@nixpkgs.nixlore.dev>
In-Reply-To: <181527.patch.2b0d631ac049@nixpkgs.nixlore.dev>
References: <181527@nixpkgs.nixlore.dev> <181527.patch.2b0d631ac049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181527#discussion_r922237765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seaweedfs/default.nix b/pkgs/applications/networking/seaweedfs/default.nix
> @@ -1,22 +1,22 @@
>  { lib
>  , fetchFromGitHub
> -, buildGoModule
> +, buildGo118Module

Please move this to top-level so it can easily be cleaned with the go 1.18 bump.
