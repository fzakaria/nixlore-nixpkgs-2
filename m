From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sipyco: init at version 1.4
Date: Sun, 23 Apr 2023 22:58:23 +0000
Message-ID: <227876.rc1174666586@nixpkgs.nixlore.dev>
In-Reply-To: <227876.patch.6fc212ee7904@nixpkgs.nixlore.dev>
References: <227876@nixpkgs.nixlore.dev> <227876.patch.6fc212ee7904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227876#discussion_r1174666586
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sipyco/default.nix b/pkgs/development/python-modules/sipyco/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, pythonOlder
> +, pytestCheckHook
> +, numpy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sipyco";
> +  version = "v1.4";

```suggestion
  version = "1.4";
```
The "v" is a prefix.
