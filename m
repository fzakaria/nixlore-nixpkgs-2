From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyhaversion: 20.12.1 -> 21.3.0
Date: Wed, 31 Mar 2021 19:18:53 +0000
Message-ID: <118160.rc605158391@nixpkgs.nixlore.dev>
In-Reply-To: <118160.rc605156985@nixpkgs.nixlore.dev>
References: <118160@nixpkgs.nixlore.dev> <118160.rc605156985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118160#discussion_r605158391
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhaversion/default.nix b/pkgs/development/python-modules/pyhaversion/default.nix
> @@ -32,7 +32,6 @@ buildPythonPackage rec {
>  
>    checkInputs = [
>      aresponses
> -    awesomeversion

No, it's a requirement. Thus, still in `propagatedBuildInputs`.
