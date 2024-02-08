From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Thu, 08 Feb 2024 22:15:13 +0000
Message-ID: <244062.rc1483651961@nixpkgs.nixlore.dev>
In-Reply-To: <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1483651961
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu/package.nix b/pkgs/by-name/ba/bambu/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation
> +{
> +  pname = "bambu";
> +  version = bambu-unwrapped.version;
> +
> +  buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
