From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnc: init at 0.4
Date: Sat, 19 Nov 2022 12:02:44 +0000
Message-ID: <201850.rc1027081482@nixpkgs.nixlore.dev>
In-Reply-To: <201850.patch.12211ababf25@nixpkgs.nixlore.dev>
References: <201850@nixpkgs.nixlore.dev> <201850.patch.12211ababf25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201850#discussion_r1027081482
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mnc/default.nix b/pkgs/tools/misc/mnc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, fetchFromSourcehut
> +, buildGoModule
> +}:
> +
> +buildGoModule rec {
> +  pname = "mnc";
> +  version = "0.4";
> +  vendorSha256 = "sha256-H0KmGTWyjZOZLIEWophCwRYPeKLxBC050RI7cMXNbPs=";

```suggestion

  vendorSha256 = "sha256-H0KmGTWyjZOZLIEWophCwRYPeKLxBC050RI7cMXNbPs=";
```
