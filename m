From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetporch init at unstable-2023-10-16
Date: Thu, 19 Oct 2023 06:51:05 +0000
Message-ID: <258879.rc1364999982@nixpkgs.nixlore.dev>
In-Reply-To: <258879.r1686855955@nixpkgs.nixlore.dev>
References: <258879@nixpkgs.nixlore.dev> <258879.r1686855955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258879#discussion_r1364999982
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/jetporch/default.nix b/pkgs/tools/admin/jetporch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchurl, openssl,
> +  pkg-config,
> +  writeText,
> +  ... }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "jetporch";
> +  version = "unstable-2023-11-18";

```suggestion
  version = "unstable-2023-10-16";
```
The date has to be the commit date.
(There is also a newer commit from seven hours ago, but it doesn't look relevant for our package.)
