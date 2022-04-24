From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.platformdirs: 2.5.1 -> 2.5.2
Date: Sun, 24 Apr 2022 07:04:32 +0000
Message-ID: <169926.rc857077839@nixpkgs.nixlore.dev>
In-Reply-To: <169926.rc856932755@nixpkgs.nixlore.dev>
References: <169926@nixpkgs.nixlore.dev> <169926.rc856932755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169926#discussion_r857077839
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/platformdirs/default.nix b/pkgs/development/python-modules/platformdirs/default.nix
> @@ -1,32 +1,29 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
> -  src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-z6WIwTWLlc/chNRxt3dqqa/IxYj1BBTcQ6OcfliHrvA=";
> +  src = fetchPypi {

Because the new `hatchling` build system requires version metadata which isn't available from a source clone.
