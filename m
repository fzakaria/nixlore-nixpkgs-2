From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crccheck: 0.6 -> 1.0
Date: Tue, 19 Jan 2021 15:33:52 +0000
Message-ID: <109961.rc560267324@nixpkgs.nixlore.dev>
In-Reply-To: <109961.patch.237dcf208abe@nixpkgs.nixlore.dev>
References: <109961@nixpkgs.nixlore.dev> <109961.patch.237dcf208abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109961#discussion_r560267324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crccheck/default.nix b/pkgs/development/python-modules/crccheck/default.nix
> @@ -1,18 +1,21 @@
> [...]
> +    sha256 = "1ay9lgy80j7lklm07iw2wq7giwnv9fbv50mncblqlc39y322vi0p";
>    };
>  
> +  disabled = !isPy3k;
> +
>    meta = with lib; {
>      description = "Python library for CRCs and checksums";
>      homepage = "https://bitbucket.org/martin_scharrer/crccheck";

That link is dead. Pypi mentions https://sourceforge.net/projects/crccheck/. Can you replace it?
