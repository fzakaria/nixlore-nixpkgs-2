From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Mon, 01 Aug 2022 21:50:55 +0000
Message-ID: <179963.rc934946680@nixpkgs.nixlore.dev>
In-Reply-To: <179963.rc934928850@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.rc934928850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r934946680
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -1,22 +1,70 @@
> [...]
>  , copyDesktopItems
> -, undmg
> +, autoPatchelfHook
> +, callPackage
>  , jdk
> +, libX11
> +, musl
> +, component ? "ui"

done
