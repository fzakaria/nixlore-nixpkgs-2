From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wavefile: init at 1.5
Date: Tue, 09 Nov 2021 03:48:46 +0000
Message-ID: <145156.rc745267954@nixpkgs.nixlore.dev>
In-Reply-To: <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
References: <145156@nixpkgs.nixlore.dev> <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145156#discussion_r745267954
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wavefile/default.nix b/pkgs/development/python-modules/wavefile/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, libsndfile
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "wavefile";
> +  version = "1.5";
> +  format = "setuptools";
> +  disabled = pythonOlder "2.0";

there's no way this will ever come into play, you can just remove it
```suggestion
```
