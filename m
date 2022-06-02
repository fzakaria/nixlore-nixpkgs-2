From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Thu, 02 Jun 2022 22:10:45 +0000
Message-ID: <172237.rc888451134@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r888451134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/bootspec/default.nix b/pkgs/tools/nix/bootspec/default.nix
> @@ -0,0 +1,24 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "bootspec";
> +  version = "2022-05-31-unstable";

```suggestion
  version = "unstable-2022-05-31";
```
