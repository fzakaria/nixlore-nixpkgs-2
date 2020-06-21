From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmod: init at 0.4.0
Date: Sun, 21 Jun 2020 06:49:39 +0000
Message-ID: <91196.rc443188174@nixpkgs.nixlore.dev>
In-Reply-To: <91196.patch.5f48a53f6912@nixpkgs.nixlore.dev>
References: <91196@nixpkgs.nixlore.dev> <91196.patch.5f48a53f6912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91196#discussion_r443188174
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/fastmod/default.nix b/pkgs/tools/text/fastmod/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, fetchFromGitHub
> +, rustPlatform
> +, Security
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "fastmod";
> +  version = "v0.4.0";

```suggestion
  version = "0.4.0";
```
