From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3packages.meteoalertapi: init at 0.1.8
Date: Thu, 03 Jun 2021 20:38:30 +0000
Message-ID: <125559.rc645109891@nixpkgs.nixlore.dev>
In-Reply-To: <125559.rc645101257@nixpkgs.nixlore.dev>
References: <125559@nixpkgs.nixlore.dev> <125559.rc645101257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125559#discussion_r645109891
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meteoalertapi/default.nix b/pkgs/development/python-modules/meteoalertapi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # Tests require network access
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "meteoalertapi" ];
> +
> +  meta = with lib; {
> +    description = " Python wrapper for MeteoAlarm.org";

Thanks
