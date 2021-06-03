From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3packages.meteoalertapi: init at 0.1.8
Date: Thu, 03 Jun 2021 20:38:42 +0000
Message-ID: <125559.rc645110015@nixpkgs.nixlore.dev>
In-Reply-To: <125559.rc645101767@nixpkgs.nixlore.dev>
References: <125559@nixpkgs.nixlore.dev> <125559.rc645101767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125559#discussion_r645110015
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meteoalertapi/default.nix b/pkgs/development/python-modules/meteoalertapi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "meteoalertapi" ];
> +
> +  meta = with lib; {
> +    description = " Python wrapper for MeteoAlarm.org";
> +    homepage = "https://github.com/rolfberkenbosch/meteoalert-api";
> +    license = with licenses; [ cc0 ];

Thanks, fixed.
