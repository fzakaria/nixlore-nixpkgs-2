From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restream: init at 1.1
Date: Tue, 27 Apr 2021 23:36:50 +0000
Message-ID: <120596.rc621695530@nixpkgs.nixlore.dev>
In-Reply-To: <120596@nixpkgs.nixlore.dev>
References: <120596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120596#discussion_r621695530
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/reStream/default.nix b/pkgs/applications/misc/remarkable/reStream/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share}
> +
> +    # copy the reMarkable ARM binary to the output directory
> +    cp ${src}/restream.arm.static $out/share

```suggestion
    cp ${src}/restream.arm.static $out/libexec
```
