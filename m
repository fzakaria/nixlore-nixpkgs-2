From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiggle: cleanup
Date: Tue, 15 Jun 2021 10:59:07 +0000
Message-ID: <126900.rc651679669@nixpkgs.nixlore.dev>
In-Reply-To: <126900.patch.d809bdaf36b4@nixpkgs.nixlore.dev>
References: <126900@nixpkgs.nixlore.dev> <126900.patch.d809bdaf36b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126900#discussion_r651679669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wiggle/default.nix b/pkgs/development/tools/wiggle/default.nix
> @@ -1,11 +1,13 @@
> [...]
> -
> -  src = fetchurl {
> -    url = "https://github.com/neilbrown/wiggle/archive/v1.3.tar.gz";
> +  src = fetchFromGitHub {
> +    owner = "neilbrown";
> +    repo = "wiggle";
> +    rev = "v${version}";
>      sha256 = "sha256-/5LPATPB9NzjNWPiY8sw59229KvfhtQnsewUkL7CWvo=";

```suggestion
    sha256 = "sha256-rlHhYzP81lfblZvtZ1lhiq4iQ6WRpBYukoGqpVP+NKI=";
```
