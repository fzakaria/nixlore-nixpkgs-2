From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usql: 0.12.13 -> 0.13.1
Date: Mon, 21 Nov 2022 22:09:02 +0000
Message-ID: <201240.rc1028559470@nixpkgs.nixlore.dev>
In-Reply-To: <201240.patch.88026925377e@nixpkgs.nixlore.dev>
References: <201240@nixpkgs.nixlore.dev> <201240.patch.88026925377e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201240#discussion_r1028559470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/usql/default.nix b/pkgs/applications/misc/usql/default.nix
> @@ -1,32 +1,44 @@
> [...]
> +    if stdenv.isDarwin then
> +      "sha256-aq2RtuYSNh7wc7rtEKxUv8FvWyTlxKF8/tvgxPVjbe4="
> +    else
> +      "sha256-9fAdfPqsIFFdfH6dBD/xSb8wmAszwxKxS7ovsHAR0cY=";
> +
> +in buildGoModule rec {
> +  inherit vendorHash;
> +

```suggestion
```
