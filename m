From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgithub: type leaveDotGit properly
Date: Fri, 03 Jun 2022 16:04:36 +0000
Message-ID: <176096.rc889094860@nixpkgs.nixlore.dev>
In-Reply-To: <176096.rc888948917@nixpkgs.nixlore.dev>
References: <176096@nixpkgs.nixlore.dev> <176096.rc888948917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176096#discussion_r889094860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -1,7 +1,7 @@
>  { lib, fetchgit, fetchzip }:
>  
>  { owner, repo, rev, name ? "source"
> -, fetchSubmodules ? false, leaveDotGit ? null
> +, fetchSubmodules ? false, leaveDotGit ? false

hmmm, right.
