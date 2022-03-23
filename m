From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoadb: init at unstable-2020-06-01
Date: Wed, 23 Mar 2022 02:35:35 +0000
Message-ID: <165244.rc832792816@nixpkgs.nixlore.dev>
In-Reply-To: <165244.patch.ab3d94d38187@nixpkgs.nixlore.dev>
References: <165244@nixpkgs.nixlore.dev> <165244.patch.ab3d94d38187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165244#discussion_r832792816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/autoadb/default.nix b/pkgs/misc/autoadb/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "autoadb";
> +  version = "20200601";

```suggestion
  version = "unstable-2020-06-01";
```
