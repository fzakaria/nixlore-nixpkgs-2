From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 19 Jun 2023 21:56:03 +0000
Message-ID: <238378.rc1234504437@nixpkgs.nixlore.dev>
In-Reply-To: <238378@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1234504437
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/omorfi/omorfi-python.nix b/pkgs/applications/misc/omorfi/omorfi-python.nix
> @@ -0,0 +1,23 @@
> +{ pkgs
> +, lib
> +, hfst-python
> +, omorfi }:
> +
> +pkgs.python3Packages.buildPythonPackage {

```suggestion
{ python3Packages
, lib
, hfst-python
, omorfi
}:

python3Packages.buildPythonPackage {
```
