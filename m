From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] math-preview: init at 5.1.1
Date: Wed, 06 Sep 2023 17:13:29 +0000
Message-ID: <243599.rc1317600343@nixpkgs.nixlore.dev>
In-Reply-To: <243599.patch.0e4ecb13e717@nixpkgs.nixlore.dev>
References: <243599@nixpkgs.nixlore.dev> <243599.patch.0e4ecb13e717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243599#discussion_r1317600343
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/math-review/default.nix b/pkgs/tools/text/math-review/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "math-preview";
> +  version = "5.1.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "matsievskiysv";
> +    repo = "math-preview";
> +    rev = "v${version}";
> +    sha256 = "sha256-P3TZ/D6D2PvwPV6alSrDEQujzgI8DhK4VOuCC0BCIFo=";

```suggestion
    hash = "sha256-P3TZ/D6D2PvwPV6alSrDEQujzgI8DhK4VOuCC0BCIFo=";
```
