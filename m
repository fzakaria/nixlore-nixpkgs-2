From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:07:36 +0000
Message-ID: <120009.rc617112799@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.cdc750d79733@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.cdc750d79733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617112799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  # * dparse2 is a "Temp fork for Python 2 support", but pdfminer requires
> +  # Python 3, so it's "fine" to leave dparse2 unpackaged and use the "normal"
> +  # version
> +  # * ftfy was pinned for similar reasons (to support Python 2), but rather than
> +  # packaging an older version, I figured it would be better to remove the
> +  # erroneous (at least for our usage) version bound
> +  preBuild = ''

```suggestion
  postBuild = ''
```
