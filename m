From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: switch to fetchFromGitHub
Date: Wed, 05 Jan 2022 21:03:33 +0000
Message-ID: <153482.rc779135191@nixpkgs.nixlore.dev>
In-Reply-To: <153482.patch.0c8ea70368ba@nixpkgs.nixlore.dev>
References: <153482@nixpkgs.nixlore.dev> <153482.patch.0c8ea70368ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153482#discussion_r779135191
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcec/default.nix b/pkgs/development/libraries/libcec/default.nix
> @@ -1,12 +1,14 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/Pulse-Eight/libcec/archive/libcec-${version}.tar.gz";
> -    sha256 = "0xrkrcgfgr5r8r0854bw3i9jbq4jmf8nzc5vrrx2sxzvlkbrc1h9";
> +  src = fetchFromGitHub {
> +    owner = "Pulse-Eight";
> +    repo = "libcec";
> +    rev = "libcec-${version}";
> +    sha256 = "sha256-txHJxKAyk7e9fNQvVkLnlnnQ7EJTB58enDe8rgy99fo=";

```suggestion
    sha256 = "sha256-OWqCn7Z0KG8sLlfMWd0btJIFJs79ET3Y1AV/y/Kj2TU=";
```
