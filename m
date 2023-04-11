From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbrola: split derivation for bin and data files
Date: Tue, 11 Apr 2023 15:13:20 +0000
Message-ID: <219898.rc1162973625@nixpkgs.nixlore.dev>
In-Reply-To: <219898.patch.c4e4e5294bce@nixpkgs.nixlore.dev>
References: <219898@nixpkgs.nixlore.dev> <219898.patch.c4e4e5294bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219898#discussion_r1162973625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
> @@ -1,42 +1,74 @@
> [...]
> +      description = "Speech synthesizer based on the concatenation of diphones (binary only)";
> +    };
> +  };
> +
> +in
> +symlinkJoin {
> +  inherit pname;
> +  inherit version;

```suggestion
  inherit pname version meta;
```
