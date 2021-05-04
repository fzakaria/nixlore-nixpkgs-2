From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] esphome: remove dotlambda from maintainers
Date: Tue, 04 May 2021 11:52:37 +0000
Message-ID: <121672.rc625717106@nixpkgs.nixlore.dev>
In-Reply-To: <121672.patch.1305493e6671@nixpkgs.nixlore.dev>
References: <121672@nixpkgs.nixlore.dev> <121672.patch.1305493e6671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121672#discussion_r625717106
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
> @@ -22,6 +22,6 @@ buildPythonPackage rec {
>      description = "Python Client for ESPHome native API";
>      homepage = "https://github.com/esphome/aioesphomeapi";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ dotlambda ];
> +    maintainers = with maintainers; [ fab ];

Added myself as this is a pretty popular integration in Home Assistant.
