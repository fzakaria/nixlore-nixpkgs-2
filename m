From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html5validator: init at 0.3.3
Date: Fri, 12 Jun 2020 17:07:04 +0000
Message-ID: <90190.rc439541427@nixpkgs.nixlore.dev>
In-Reply-To: <90190.patch.39b081fcd73a@nixpkgs.nixlore.dev>
References: <90190@nixpkgs.nixlore.dev> <90190.patch.39b081fcd73a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90190#discussion_r439541427
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/html5validator/default.nix b/pkgs/applications/misc/html5validator/default.nix
> @@ -0,0 +1,22 @@
> +{ buildPythonPackage, fetchFromGitHub, nose, openjdk, stdenv }:
> +buildPythonPackage rec {
> +  pname = "html5validator";
> +  version = "0.3.3";
> +  propagatedBuildInputs = [openjdk];
> +
> +  checkInputs = [nose];

```suggestion
  checkInputs = [ nose ];
```
