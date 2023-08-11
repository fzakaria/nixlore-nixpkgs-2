From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sabnbzd: 3.7.2 -> 4.0.3
Date: Fri, 11 Aug 2023 05:30:41 +0000
Message-ID: <248411.rc1290909325@nixpkgs.nixlore.dev>
In-Reply-To: <248411.patch.457598e564e8@nixpkgs.nixlore.dev>
References: <248411@nixpkgs.nixlore.dev> <248411.patch.457598e564e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248411#discussion_r1290909325
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sabctools/default.nix b/pkgs/development/python-modules/sabctools/default.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +}:
> +buildPythonPackage rec {
> +  pname = "sabctools";
> +  version = "7.0.2"; # needs to match version sabnzbd expects, e.g. https://github.com/sabnzbd/sabnzbd/blob/4.0.x/requirements.txt#L3

I suggest adding a `passthru.tests.sabnzbd`.
