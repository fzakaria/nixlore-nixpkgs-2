From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rgxg: init at 0.1.2
Date: Sat, 03 Oct 2020 13:38:22 +0000
Message-ID: <99422.rc499148668@nixpkgs.nixlore.dev>
In-Reply-To: <99422.patch.90e603fcecf4@nixpkgs.nixlore.dev>
References: <99422@nixpkgs.nixlore.dev> <99422.patch.90e603fcecf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99422#discussion_r499148668
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rgxg/default.nix b/pkgs/tools/text/rgxg/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.1.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/rgxg/rgxg/releases/download/v${version}/rgxg-${version}.tar.gz";
> +    sha256 = "554741f95dcc320459875c248e2cc347b99f809d9555c957d763d3d844e917c6";
> +  };
> +
> +  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];

```suggestion
```

Unneeded. It isn't a huge package to be so overly split.
