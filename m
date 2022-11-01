From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Tue, 01 Nov 2022 22:34:51 +0000
Message-ID: <198963.rc1010964313@nixpkgs.nixlore.dev>
In-Reply-To: <198963.patch.bb0323856c99@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.patch.bb0323856c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1010964313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/mgmt/default.nix b/pkgs/applications/system/mgmt/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, runtimeShell
> +}:
> +let
> +  rev = "d8820fa1855668d9e0f7a7829d9dd0d122b2c5a9";
> +in
> +buildGoModule rec {
> +  pname = "mgmt";
> +  version = "0.0.22-20221024063838-${builtins.substring 0 12 rev}";

Please use the unstable-XXXX-XX-XX format where XXXX-XX-XX is the date of the commit. The git hash is not required here.
