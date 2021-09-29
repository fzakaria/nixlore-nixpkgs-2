From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: add extra paths for macOS applications
Date: Wed, 29 Sep 2021 18:53:22 +0000
Message-ID: <139836.rc718797673@nixpkgs.nixlore.dev>
In-Reply-To: <139836.rc718485334@nixpkgs.nixlore.dev>
References: <139836@nixpkgs.nixlore.dev> <139836.rc718485334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139836#discussion_r718797673
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
> @@ -76,7 +76,7 @@ wrapQtAppsHook() {
>      [ -z "$wrapQtAppsHookHasRun" ] || return 0
>      wrapQtAppsHookHasRun=1
>  
> -    local targetDirs=( "$prefix/bin" "$prefix/sbin" "$prefix/libexec"  )
> +    local targetDirs=( "$prefix/bin" "$prefix/sbin" "$prefix/libexec" "$prefix/Applications" "$prefix/"*".app" )

Fair enough
