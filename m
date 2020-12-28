From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pykka: 2.0.1 -> 2.0.3
Date: Mon, 28 Dec 2020 00:48:18 +0000
Message-ID: <107629.rc549182634@nixpkgs.nixlore.dev>
In-Reply-To: <107629.rc549025128@nixpkgs.nixlore.dev>
References: <107629@nixpkgs.nixlore.dev> <107629.rc549025128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107629#discussion_r549182634
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykka/default.nix b/pkgs/development/python-modules/pykka/default.nix
> @@ -1,27 +1,20 @@
> [...]
> -  meta = with stdenv.lib; {
> -    homepage = "http://www.pykka.org";
> +  meta = with lib; {
> +    homepage = "https://www.pykka.org/";
>      description = "A Python implementation of the actor model";
> +    changelog = "https://github.com/jodal/pykka/blob/v${version}/docs/changes.rst";
>      license = licenses.asl20;
> -    maintainers = [];

I added myself as maintainer :)
