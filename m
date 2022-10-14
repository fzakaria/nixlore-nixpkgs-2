From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pattypan: init at 22.03
Date: Fri, 14 Oct 2022 01:03:57 +0000
Message-ID: <193698.rc995243268@nixpkgs.nixlore.dev>
In-Reply-To: <193698.patch.b401f9f9588d@nixpkgs.nixlore.dev>
References: <193698@nixpkgs.nixlore.dev> <193698.patch.b401f9f9588d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193698#discussion_r995243268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pattypan/default.nix b/pkgs/applications/misc/pattypan/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    export JAVA_TOOL_OPTIONS="-Dfile.encoding=UTF8"
> +    ant
> +    runHook postBuild
> +  '';
> +  inherit jre;

```suggestion
```
