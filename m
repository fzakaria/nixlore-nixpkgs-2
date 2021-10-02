From: "matilde-ametrine" <matilde-ametrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.obspy: init at 1.2.2
Date: Sat, 02 Oct 2021 18:17:51 +0000
Message-ID: <140233.rc720711361@nixpkgs.nixlore.dev>
In-Reply-To: <140233.rc720696218@nixpkgs.nixlore.dev>
References: <140233@nixpkgs.nixlore.dev> <140233.rc720696218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140233#discussion_r720711361
X-GitHub-Login: matilde-ametrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/obspy/default.nix b/pkgs/development/python-modules/obspy/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # Tests require Internet access.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "obspy" ];
> +
> +  meta = with lib; {
> +    description = "Python framework for seismological observatories";
> +    homepage = https://www.obspy.org;

Looks like you're right (https://github.com/NixOS/rfcs/pull/45). Changed.
