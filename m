From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.1.3 -> 4.2
Date: Fri, 21 May 2021 15:46:40 +0000
Message-ID: <123901.rc637022059@nixpkgs.nixlore.dev>
In-Reply-To: <123901.rc637020685@nixpkgs.nixlore.dev>
References: <123901@nixpkgs.nixlore.dev> <123901.rc637020685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123901#discussion_r637022059
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -119,9 +124,9 @@ in buildPythonApplication rec {
>    };
>  
>    meta = {
> -    homepage = "http://xpra.org/";
> +    homepage = "https://xpra.org/";
>      downloadPage = "https://xpra.org/src/";
> -    downloadURLRegexp = "xpra-.*[.]tar[.]xz$";
> +    downloadURLRegexp = "xpra-.*[.]tar[.][gx]z$";

I think it must be used by the updater script? (pkgs/tools/X11/xpra/update.sh). I added gz, because I noticed some releases were .tar.gz, and some were .tar.xz
