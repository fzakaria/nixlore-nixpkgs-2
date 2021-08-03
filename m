From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/misc: replace name with pname&version
Date: Tue, 03 Aug 2021 11:28:03 +0000
Message-ID: <132359.rc681671289@nixpkgs.nixlore.dev>
In-Reply-To: <132359.patch.1450bc80fbd2@nixpkgs.nixlore.dev>
References: <132359@nixpkgs.nixlore.dev> <132359.patch.1450bc80fbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132359#discussion_r681671289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dvtm/unstable.nix b/pkgs/tools/misc/dvtm/unstable.nix
> @@ -1,6 +1,7 @@
>  {callPackage, fetchFromGitHub, fetchpatch}:
>  callPackage ./dvtm.nix {
> -  name = "dvtm-unstable-2018-03-31";
> +  pname = "dvtm-unstable";
> +  version = "2018-03-31";

```suggestion
  pname = "dvtm";
  version = "unstable-2018-03-31";
```
