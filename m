From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskspooler: init at 1.0
Date: Wed, 23 Jun 2021 11:40:07 +0000
Message-ID: <127881.rc657011669@nixpkgs.nixlore.dev>
In-Reply-To: <127881.patch.ca8b252d19cc@nixpkgs.nixlore.dev>
References: <127881@nixpkgs.nixlore.dev> <127881.patch.ca8b252d19cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127881#discussion_r657011669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/taskspooler/default.nix b/pkgs/tools/system/taskspooler/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchurl {
> +    url = "https://vicerveza.homeunix.net/%7Eviric/wsgi-bin/hgweb.wsgi/ts/archive/a415e55ad9bd.tar.gz";
> +    sha256= "08gss0pjqa84dbldlmg95rczrr9yp6sz30fbbn8wbnp93k7brzm2";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  configurePhase = ''

```suggestion
  postPatch = ''
```
