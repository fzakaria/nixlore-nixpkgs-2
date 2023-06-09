From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: update outdated patch link
Date: Fri, 09 Jun 2023 01:55:45 +0000
Message-ID: <236764.rc1223746814@nixpkgs.nixlore.dev>
In-Reply-To: <236764.rc1223735473@nixpkgs.nixlore.dev>
References: <236764@nixpkgs.nixlore.dev> <236764.rc1223735473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236764#discussion_r1223746814
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
> @@ -49,8 +49,8 @@ in {
>      (fetchpatch {
>        name = "CVE-2020-35492.patch";
>        includes = [ "src/cairo-image-compositor.c" ];
> -      url = "https://github.com/freedesktop/cairo/commit/78266cc8c0f7a595cfe8f3b694bfb9bcc3700b38.patch";
> -      sha256 = "048nzfz7rkgqb9xs0dfs56qdw7ckkxr87nbj3p0qziqdq4nb6wki";
> +      url = "https://gitlab.freedesktop.org/cairo/cairo/commit/78266cc8c0f7a595cfe8f3b694bfb9bcc3700b38.patch";

updated the url, also updated the other urls in a separate commit to be a bit more consistent
