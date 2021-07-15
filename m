From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cgoban: init at 3.5.23
Date: Thu, 15 Jul 2021 17:05:25 +0000
Message-ID: <130285.rc670656004@nixpkgs.nixlore.dev>
In-Reply-To: <130285.patch.ab4b1f87fd7e@nixpkgs.nixlore.dev>
References: <130285@nixpkgs.nixlore.dev> <130285.patch.ab4b1f87fd7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130285#discussion_r670656004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cgoban/default.nix b/pkgs/games/cgoban/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      cp ${src} $out/lib/cgoban.jar
> +    '';
> +  };
> +  cgoban_sh = writers.writeBash "cgoban" "${adoptopenjdk-jre-bin}/bin/java -jar ${cgoban_jar}/lib/cgoban.jar";
> +
> +in stdenv.mkDerivation {
> +  pname = "cgoban";
> +  version = ver;

```suggestion
  version = "3.5.23";
```
