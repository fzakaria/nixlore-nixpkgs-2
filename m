From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzstream: init at 1.5
Date: Mon, 25 Jan 2021 17:57:44 +0000
Message-ID: <110330.rc563928470@nixpkgs.nixlore.dev>
In-Reply-To: <110330.patch.8d6960141862@nixpkgs.nixlore.dev>
References: <110330@nixpkgs.nixlore.dev> <110330.patch.8d6960141862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110330#discussion_r563928470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gzstream/default.nix b/pkgs/development/libraries/gzstream/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    url = "https://archive.org/download/httpswww.cs.unc.eduresearchcompgeomgzstreamgzstream.tgz/gzstream.tgz";
> +    sha256 = "00y19pqjsdj5zcrx4p9j56pl73vayfwnb7y2hvp423nx0cwv5b4r";
> +  };
> +
> +  buildInputs = [ zlib ];
> +
> +  # Remove precompiled object file.
> +  preBuild = ''

```suggestion
  postPatch = ''
```
