From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcard: init at 0.7.1
Date: Thu, 24 Aug 2023 01:35:53 +0000
Message-ID: <251061.rc1303692951@nixpkgs.nixlore.dev>
In-Reply-To: <251061.patch.ac569fc83554@nixpkgs.nixlore.dev>
References: <251061@nixpkgs.nixlore.dev> <251061.patch.ac569fc83554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251061#discussion_r1303692951
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/qcard/default.nix b/pkgs/tools/networking/qcard/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "0.7.1";
> +  src = fetchFromSourcehut {
> +    owner = "~psic4t";
> +    repo = "qcard";
> +    rev = version;
> +    hash = "sha256-OwmJSeAOZTX7jMhoLHSIJa0jR8zCadISQF/PqFqltRY=";
> +  };
> +  vendorHash = null;

```suggestion

  vendorHash = null;
```
