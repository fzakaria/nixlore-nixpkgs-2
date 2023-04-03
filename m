From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blast-bin: init at 2.13.0
Date: Mon, 03 Apr 2023 06:08:45 +0000
Message-ID: <224345.rc1155516395@nixpkgs.nixlore.dev>
In-Reply-To: <224345.patch.cddb4a24bab4@nixpkgs.nixlore.dev>
References: <224345@nixpkgs.nixlore.dev> <224345.patch.cddb4a24bab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224345#discussion_r1155516395
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/blast/bin.nix b/pkgs/applications/science/biology/blast/bin.nix
> @@ -0,0 +1,60 @@
> [...]
> +      url = "https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-x64-arm-linux.tar.gz";
> +      hash = "sha256-vY8K66k7KunpBUjFsJTTb+ur5n1XmU0/mYxhZsi9ycs=";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-x64-macosx.tar.gz";
> +      hash = "sha256-Y0JlOUl9Ego6LTxTCNny3P5c1H3fApPXQm7Z6Zhq9RA=";
> +    };
> +    aarch64-darwin = x86_64-darwin;

If the macOS build isn't universal:

```suggestion
```

Otherwise, LGTM.
