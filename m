From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wavefile: init at 1.5
Date: Wed, 10 Nov 2021 12:35:53 +0000
Message-ID: <145156.rc746545135@nixpkgs.nixlore.dev>
In-Reply-To: <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
References: <145156@nixpkgs.nixlore.dev> <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145156#discussion_r746545135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wavefile/default.nix b/pkgs/development/python-modules/wavefile/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "wavefile";
> +  version = "1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "vokimon";
> +    repo = "python-${pname}";
> +    rev = "a915ec275bf85602180c1fc95e6919b4d4120d99";

```suggestion
    rev = "python-wavefile-${version}";
```
