From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmove: init at 1.2
Date: Fri, 05 May 2023 12:41:44 +0000
Message-ID: <229453.rc1186046263@nixpkgs.nixlore.dev>
In-Reply-To: <229453.rc1185952878@nixpkgs.nixlore.dev>
References: <229453@nixpkgs.nixlore.dev> <229453.rc1185952878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229453#discussion_r1186046263
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/proxmove/default.nix b/pkgs/tools/admin/proxmove/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "proxmove";
> +  version = "1.2";

I am just searching out a clear idea of where convention lies in this area :)
