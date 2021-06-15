From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 2021.6.4 -> 2021.6.5
Date: Tue, 15 Jun 2021 19:36:16 +0000
Message-ID: <126984.rc652094836@nixpkgs.nixlore.dev>
In-Reply-To: <126984.patch.fa7c441c3337@nixpkgs.nixlore.dev>
References: <126984@nixpkgs.nixlore.dev> <126984.patch.fa7c441c3337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126984#discussion_r652094836
X-GitHub-Login: mweinelt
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

I have no interest in this component, but you seemed to already maintain the garminconnect-aio component.
