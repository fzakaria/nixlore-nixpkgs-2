From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] python3Packages.pyjwt: mark insecure
Date: Mon, 13 Jun 2022 17:02:31 +0000
Message-ID: <177451.rc895945687@nixpkgs.nixlore.dev>
In-Reply-To: <177451.patch.fa1b06bcb89e@nixpkgs.nixlore.dev>
References: <177451@nixpkgs.nixlore.dev> <177451.patch.fa1b06bcb89e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177451#discussion_r895945687
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
> @@ -36,5 +36,8 @@ buildPythonPackage rec {
>      homepage = "https://github.com/jpadilla/pyjwt";
>      license = licenses.mit;
>      maintainers = with maintainers; [ prikhi ];
> +    knownVulnerabilities = [
> +      "CVE-2022-29217"

https://github.com/jpadilla/pyjwt/security/advisories/GHSA-ffqj-6fqr-9h24
