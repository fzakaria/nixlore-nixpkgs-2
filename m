From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-07-15
Date: Mon, 18 Jul 2022 10:29:48 +0000
Message-ID: <181620.rc923200250@nixpkgs.nixlore.dev>
In-Reply-To: <181620.rc923167715@nixpkgs.nixlore.dev>
References: <181620@nixpkgs.nixlore.dev> <181620.rc923167715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181620#discussion_r923200250
X-GitHub-Login: mweinelt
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

What is your proposal?
