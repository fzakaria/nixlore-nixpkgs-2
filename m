From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udig: init at 2.0.0
Date: Mon, 18 Jan 2021 22:31:16 +0000
Message-ID: <101520.rc559820343@nixpkgs.nixlore.dev>
In-Reply-To: <101520.patch.cade5d7fa549@nixpkgs.nixlore.dev>
References: <101520@nixpkgs.nixlore.dev> <101520.patch.cade5d7fa549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101520#discussion_r559820343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/udig/default.nix b/pkgs/applications/gis/udig/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    x86_64-darwin = fetchurl {
> +      url = "http://udig.refractions.net/files/downloads/udig-${version}.macosx.cocoa.x86_64.zip";
> +      sha256 = "16rcyp1zy3lr1hwjhzh6vwcgck52w66dm1qsc52gppy1f4i3f692";
> +    };
> +  };
> +  src = srcs.${stdenv.hostPlatform.system};
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

per recent contributing guide change.
