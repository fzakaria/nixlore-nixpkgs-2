From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fabs: new package
Date: Fri, 10 Mar 2023 00:10:07 +0000
Message-ID: <220370.rc1131783842@nixpkgs.nixlore.dev>
In-Reply-To: <220370.patch.177028285854@nixpkgs.nixlore.dev>
References: <220370@nixpkgs.nixlore.dev> <220370.patch.177028285854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220370#discussion_r1131783842
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kstart/default.nix b/pkgs/tools/security/kstart/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "kstart";
> +in stdenv.mkDerivation (finalAttrs: {
> +  inherit pname;
> +  version = "4.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "rra";
> +    repo = pname;

```suggestion
    repo = "kstart";
```
