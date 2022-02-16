From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.expecttest: init at 0.1.3
Date: Wed, 16 Feb 2022 14:52:26 +0000
Message-ID: <160197.rc808072818@nixpkgs.nixlore.dev>
In-Reply-To: <160197.rc807313830@nixpkgs.nixlore.dev>
References: <160197@nixpkgs.nixlore.dev> <160197.rc807313830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160197#discussion_r808072818
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expecttest/default.nix b/pkgs/development/python-modules/expecttest/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +# Check inputs
> +, python
> +, hypothesis
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "expecttest";
> +  version = "0.1.3";

Altered the rev to what looks to be the official release rev https://github.com/ezyang/expecttest/commit/1450e7fc26d5a55a2efb8cca93b0f193a259d8e1
