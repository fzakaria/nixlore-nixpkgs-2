From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Tue, 31 Jan 2023 22:03:13 +0000
Message-ID: <213845.rc1092529822@nixpkgs.nixlore.dev>
In-Reply-To: <213845.rc1092496851@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.rc1092496851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1092529822
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -31,7 +31,69 @@ mesonConfigurePhase() {
>      runHook postConfigure
>  }
>  
> +mesonBuildPhase() {

Yeah I mostly added this because I was worried it would be more confusing if meson was called directly for some tasks but not others.  I'd be happy to drop it too.  Whatever @jtojnar would prefer as the package maintainer.
