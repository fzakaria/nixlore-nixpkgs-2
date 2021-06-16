From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagination: init at 3.6
Date: Wed, 16 Jun 2021 16:45:51 +0000
Message-ID: <126728.rc652867094@nixpkgs.nixlore.dev>
In-Reply-To: <126728.patch.990a17bd02d4@nixpkgs.nixlore.dev>
References: <126728@nixpkgs.nixlore.dev> <126728.patch.990a17bd02d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126728#discussion_r652867094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/imagination/default.nix b/pkgs/applications/video/imagination/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sha256 = "139dgb9vfr2q7bxvjskykdz526xxwrn0bh463ir8m2p7rx5a3pw5";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    docbook_xsl
> +    intltool
> +    libtool

```suggestion
```

included with autoreconfHook.
