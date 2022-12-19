From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmarc-metrics-exporter: 0.6.1 -> 0.8.0
Date: Mon, 19 Dec 2022 15:19:57 +0000
Message-ID: <206523.rc1052333902@nixpkgs.nixlore.dev>
In-Reply-To: <206523.patch.29ad89a851f2@nixpkgs.nixlore.dev>
References: <206523@nixpkgs.nixlore.dev> <206523.patch.29ad89a851f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206523#discussion_r1052333902
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -34,6 +37,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      click
>      h11
> +    hatchling

This belongs in `nativeBuildInputs`.
