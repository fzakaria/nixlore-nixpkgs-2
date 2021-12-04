From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zpool-iostat-viz: init at unstable-2021-11-13
Date: Sat, 04 Dec 2021 17:45:20 +0000
Message-ID: <148565.rc762448842@nixpkgs.nixlore.dev>
In-Reply-To: <148565.rc762416865@nixpkgs.nixlore.dev>
References: <148565@nixpkgs.nixlore.dev> <148565.rc762416865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148565#discussion_r762448842
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/zpool-iostat-viz/default.nix b/pkgs/tools/filesystems/zpool-iostat-viz/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, fetchFromGitHub
> +, python3Packages
> +, installShellFiles
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "zpool-iostat-viz";
> +  version = "cdd8f3d882ab7a9990fb2d26af3e5b2bcc4bb312";

Thanks, I didn't know.
