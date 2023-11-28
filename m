From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maid: init at 0.10
Date: Tue, 28 Nov 2023 15:55:30 +0000
Message-ID: <254337.rc1408001658@nixpkgs.nixlore.dev>
In-Reply-To: <254337.r1753257495@nixpkgs.nixlore.dev>
References: <254337@nixpkgs.nixlore.dev> <254337.r1753257495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254337#discussion_r1408001658
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maid/test.nix b/pkgs/by-name/ma/maid/test.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  name = "maid-test";
> +  src = ./.;
> +
> +  dontConfigure = true;
> +  dontInstall = true;
> +

```suggestion

  nativeBuildInputs = [ maid ];

```

IMO, it's a good habit to think as if `strictDeps = true;` whenever possible.
