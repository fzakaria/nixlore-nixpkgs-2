From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsz: init at 4.1.0
Date: Mon, 31 Oct 2022 20:40:07 +0000
Message-ID: <198658.rc1009852006@nixpkgs.nixlore.dev>
In-Reply-To: <198658.patch.8f6a2a16b0d6@nixpkgs.nixlore.dev>
References: <198658@nixpkgs.nixlore.dev> <198658.patch.8f6a2a16b0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198658#discussion_r1009852006
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsz/default.nix b/pkgs/development/python-modules/nsz/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pycryptodome, enlighten, zstandard, kivy
> +, withGUI ? true

```suggestion
, withGUI ? true
, kivy
```
(the optional dependency should be grouped with the switch)
