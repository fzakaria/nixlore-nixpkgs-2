From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Mon, 07 Sep 2020 10:10:18 +0000
Message-ID: <97274.rc484334058@nixpkgs.nixlore.dev>
In-Reply-To: <97274.rc484089344@nixpkgs.nixlore.dev>
References: <97274@nixpkgs.nixlore.dev> <97274.rc484089344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97274#discussion_r484334058
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgsize/default.nix b/pkgs/development/python-modules/imgsize/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "imgsize";
> +  version = "2.1";
> +
> +  format = "wheel";

Done.  Is there a general policy against wheels?  What's wrong with them?
