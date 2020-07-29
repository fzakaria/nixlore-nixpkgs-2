From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quisk: init at 4.1.72
Date: Wed, 29 Jul 2020 08:51:31 +0000
Message-ID: <93833.rc462142661@nixpkgs.nixlore.dev>
In-Reply-To: <93833.patch.a3bf66f4872f@nixpkgs.nixlore.dev>
References: <93833@nixpkgs.nixlore.dev> <93833.patch.a3bf66f4872f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93833#discussion_r462142661
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/quisk/default.nix b/pkgs/applications/radio/quisk/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, python2, fetchPypi
> +, fftw, alsaLib, pulseaudio, wxPython }:
> +
> +python2.pkgs.buildPythonApplication rec {

```suggestion
python2Packages.buildPythonApplication rec {
```
