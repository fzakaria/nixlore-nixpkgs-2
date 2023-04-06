From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Thu, 06 Apr 2023 09:55:50 +0000
Message-ID: <223712.rc1159567880@nixpkgs.nixlore.dev>
In-Reply-To: <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev> <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#discussion_r1159567880
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/pyrosimple/default.nix b/pkgs/applications/networking/p2p/pyrosimple/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "pyrosimple";
> +  version = "2.7.0";
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-SMqzvTbWFHwnbMQ+6K0m1v+PybceQK5EHEuN8FB6SaU=";

```suggestion
    hash = "sha256-SMqzvTbWFHwnbMQ+6K0m1v+PybceQK5EHEuN8FB6SaU=";
```
