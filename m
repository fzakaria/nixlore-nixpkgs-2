From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fm: init at unstable-2023-07-25
Date: Fri, 11 Aug 2023 19:44:51 +0000
Message-ID: <247658.rc1291719656@nixpkgs.nixlore.dev>
In-Reply-To: <247658.patch.3907af83872c@nixpkgs.nixlore.dev>
References: <247658@nixpkgs.nixlore.dev> <247658.patch.3907af83872c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247658#discussion_r1291719656
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/fm/default.nix b/pkgs/applications/file-managers/fm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, libpanel
> +, gtksourceview5
> +, poppler
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "fm";
> +  version = "unstable-20230725";

```suggestion
  version = "unstable-2023-07-25";
```
