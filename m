From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Sat, 15 Aug 2020 05:56:52 +0000
Message-ID: <95450.rc470942739@nixpkgs.nixlore.dev>
In-Reply-To: <95450.patch.5ef9d22ef19c@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev> <95450.patch.5ef9d22ef19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#discussion_r470942739
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
> @@ -0,0 +1,95 @@
> [...]
> +let
> +  os = stdenv.lib.optionalString;
> +  majorVersion = "9.0";
> +  minorVersion = "1";
> +  version = "${majorVersion}.${minorVersion}";
> +in
> +
> +stdenv.mkDerivation rec {

```suggestion
mkDerivation rec {
```
