From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zpool-iostat-viz: init at unstable-2021-11-13
Date: Sat, 04 Dec 2021 11:31:50 +0000
Message-ID: <148565.rc762416865@nixpkgs.nixlore.dev>
In-Reply-To: <148565.patch.8b0483470310@nixpkgs.nixlore.dev>
References: <148565@nixpkgs.nixlore.dev> <148565.patch.8b0483470310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148565#discussion_r762416865
X-GitHub-Login: mkg20001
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

commonly unstable-MM-DD-YYYY is used
