From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccemux: 1.1.1 -> unstable-2023-07-08
Date: Fri, 21 Jul 2023 05:59:11 +0000
Message-ID: <243451.rc1270255184@nixpkgs.nixlore.dev>
In-Reply-To: <243451.patch.8217e2362e0d@nixpkgs.nixlore.dev>
References: <243451@nixpkgs.nixlore.dev> <243451.patch.8217e2362e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243451#discussion_r1270255184
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ccemux/default.nix b/pkgs/applications/emulators/ccemux/default.nix
> @@ -3,19 +3,19 @@
>  }:
>  
>  let
> -  version = "1.1.1";
> -  rev = "af12e2e4da586275ba931eae8f40a2201251bf59";
> +  version = "1.1.1-cct-1.106.1";

The [conventions](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming) for version attributes in the case of repo commits and not a release
>If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in "unstable-YYYY-MM-DD" format.

```suggestion
  version = "unstable-2023-07-08";
```
