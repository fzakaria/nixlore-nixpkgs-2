From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatweb: init at 0.5.5
Date: Sun, 03 Apr 2022 12:54:15 +0000
Message-ID: <166870.rc841218442@nixpkgs.nixlore.dev>
In-Reply-To: <166870.patch.9b09e3f7ad53@nixpkgs.nixlore.dev>
References: <166870@nixpkgs.nixlore.dev> <166870.patch.9b09e3f7ad53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166870#discussion_r841218442
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/whatweb/default.nix b/pkgs/tools/security/whatweb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  gems = bundlerEnv {
> +    name = "whatweb-env";
> +    inherit ruby;
> +    gemdir = ./.;
> +  };
> +
> +in
> +stdenv.mkDerivation rec {

```suggestion
in stdenv.mkDerivation rec {
```
`nixfmt` suggests this.
