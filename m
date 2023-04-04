From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 11.0.0 -> 11.0.1
Date: Tue, 04 Apr 2023 19:32:22 +0000
Message-ID: <224684.rc1157678141@nixpkgs.nixlore.dev>
In-Reply-To: <224684.patch.bcf48fab52fa@nixpkgs.nixlore.dev>
References: <224684@nixpkgs.nixlore.dev> <224684.patch.bcf48fab52fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224684#discussion_r1157678141
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,21 +1,25 @@
> [...]
>    pname = "weston";
> -  version = "11.0.0";
> +  version = "11.0.1";
>  
> -  src = fetchurl {
> -    url = "https://gitlab.freedesktop.org/wayland/weston/-/releases/${version}/downloads/weston-${version}.tar.xz";
> -    sha256 = "078y14ff9wmmbzq314f7bq1bxx0rc12xy4j362n60iamr56qs4x6";
> +  src = fetchFromGitLab {

Let's keep using the official tarballs unless there's a compelling reason to change.
