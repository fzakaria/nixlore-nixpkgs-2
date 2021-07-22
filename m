From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cgoban: init at 3.5.23
Date: Thu, 22 Jul 2021 14:03:43 +0000
Message-ID: <130285.rc674825998@nixpkgs.nixlore.dev>
In-Reply-To: <130285.rc671739493@nixpkgs.nixlore.dev>
References: <130285@nixpkgs.nixlore.dev> <130285.rc671739493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130285#discussion_r674825998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cgoban/default.nix b/pkgs/games/cgoban/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "cgoban";
> +  version = "3.5.23";
> +
> +  nativeBuildInputs = [ adoptopenjdk-jre-bin makeWrapper ];
> +
> +  src = fetchurl {
> +    url = "http://files.gokgs.com/javaBin/cgoban.jar";

```suggestion
    url = "http://web.archive.org/web/20210717230228/https://files.gokgs.com/javaBin/cgoban.jar";
```

you just use this URL. There is no real way to automatically update it.
