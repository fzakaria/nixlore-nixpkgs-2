From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 2021.6.4 -> 2021.6.5
Date: Wed, 16 Jun 2021 07:13:24 +0000
Message-ID: <126984.rc652412354@nixpkgs.nixlore.dev>
In-Reply-To: <126984.rc652094836@nixpkgs.nixlore.dev>
References: <126984@nixpkgs.nixlore.dev> <126984.rc652094836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126984#discussion_r652412354
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/garminconnect-ha/default.nix b/pkgs/development/python-modules/garminconnect-ha/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  pythonImportsCheck = [ "garminconnect_ha" ];
> +
> +  meta = with lib; {
> +    description = "Minimal Garmin Connect Python 3 API wrapper for Home Assistant";
> +    homepage = "https://github.com/cyberjunky/python-garminconnect-ha";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fab ];

Both options are fine with me.
