From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-07-15
Date: Mon, 18 Jul 2022 10:01:34 +0000
Message-ID: <181620.rc923167715@nixpkgs.nixlore.dev>
In-Reply-To: <181620@nixpkgs.nixlore.dev>
References: <181620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181620#discussion_r923167715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
> @@ -53,5 +53,5 @@ installSphinxPhase() {
>      runHook postInstallSphinx
>  }
>  
> -preBuildPhases+=" buildSphinxPhase"
> +preDistPhases+=" buildSphinxPhase"

Should we also rename ``buildSphinxPhase``?
