From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 0.10.1 -> 1.0.0 (fixes CVE-2021-3028)
Date: Sun, 17 Jan 2021 12:54:03 +0000
Message-ID: <109569.rc559177475@nixpkgs.nixlore.dev>
In-Reply-To: <109569.rc559097301@nixpkgs.nixlore.dev>
References: <109569@nixpkgs.nixlore.dev> <109569.rc559097301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109569#discussion_r559177475
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -22,7 +22,7 @@ python2Packages.buildPythonApplication rec {
>  
>    meta = {
>      description = "Tool for visualization of Git repositories";
> -    homepage = "https://github.com/esc/git-big-picture";
> +    homepage = "https://github.com/git-big-picture/git-big-picture";
>      license = lib.licenses.gpl3;

Nice to meet a fellow who cares about licensing too. It's gpl3Plus indeed. Fixed.
