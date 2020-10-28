From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiowaveform: init at 1.4.2
Date: Wed, 28 Oct 2020 16:14:49 +0000
Message-ID: <101947.rc513576315@nixpkgs.nixlore.dev>
In-Reply-To: <101947.patch.0823dcedc3d7@nixpkgs.nixlore.dev>
References: <101947@nixpkgs.nixlore.dev> <101947.patch.0823dcedc3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101947#discussion_r513576315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/audiowaveform/default.nix b/pkgs/tools/audio/audiowaveform/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "1.4.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/bbc/audiowaveform/archive/${version}.tar.gz";
> +    sha256 = "0m13hhngz3p2nm9z5rq6pkm5xy0d7qg6hvm76pvmn3mfs6avkiiz";
> +  };
> +
> +  buildInputs = [cmake boost gd libsndfile libmad libid3tag];

```suggestion
  buildInputs = [ cmake boost gd libsndfile libmad libid3tag ];
```
