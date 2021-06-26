From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.rime: 1.4.0 -> 1.5.0
Date: Sat, 26 Jun 2021 16:09:27 +0000
Message-ID: <128181.rc659186311@nixpkgs.nixlore.dev>
In-Reply-To: <128181.patch.851848fcbce2@nixpkgs.nixlore.dev>
References: <128181@nixpkgs.nixlore.dev> <128181.patch.851848fcbce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128181#discussion_r659186311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/rime-data/default.nix b/pkgs/data/misc/rime-data/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  buildInputs = [ librime ];
> +
> +  buildFlags = [ "all" ];
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  preBuild = import ./fetchSchema.nix fetchFromGitHub;
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
