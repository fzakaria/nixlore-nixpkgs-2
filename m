From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.adjusttext: init at 0.7.3
Date: Sun, 12 Sep 2021 09:03:49 +0000
Message-ID: <137462.rc706805049@nixpkgs.nixlore.dev>
In-Reply-To: <137462.patch.975d350d51db@nixpkgs.nixlore.dev>
References: <137462@nixpkgs.nixlore.dev> <137462.patch.975d350d51db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137462#discussion_r706805049
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adjustText/default.nix b/pkgs/development/python-modules/adjustText/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, numpy
> +, matplotlib
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "adjustText";

```suggestion
  pname = "adjusttext";
```

Should follow PEP-503, see https://nixos.org/manual/nixpkgs/stable/#contributing
