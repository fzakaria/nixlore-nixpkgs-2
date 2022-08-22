From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackneyed: init at 0.8.2
Date: Mon, 22 Aug 2022 19:55:05 +0000
Message-ID: <179664.rc951854752@nixpkgs.nixlore.dev>
In-Reply-To: <179664.patch.b3eb3a35edbb@nixpkgs.nixlore.dev>
References: <179664@nixpkgs.nixlore.dev> <179664.patch.b3eb3a35edbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179664#discussion_r951854752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/hackneyed/default.nix b/pkgs/data/icons/hackneyed/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "hackneyed-x11-cursors";
> +    rev = version;
> +    sha256 = "sha256-Wtrw/EzxCj4cAyfdBp0OJE4+c6FouW7+b6nFTLxdXNY=";
> +  };
> +
> +  buildInputs = [ imagemagick6 inkscape xcursorgen ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
