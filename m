From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyfakewebcam: init at 0.1.0
Date: Tue, 27 Jul 2021 09:24:04 +0000
Message-ID: <131617.rc677276464@nixpkgs.nixlore.dev>
In-Reply-To: <131617.rc677246550@nixpkgs.nixlore.dev>
References: <131617@nixpkgs.nixlore.dev> <131617.rc677246550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131617#discussion_r677276464
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfakewebcam/default.nix b/pkgs/development/python-modules/pyfakewebcam/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  # No tests are available
> +  doCheck = false;
> +  pythonImportsCheck = [ "pyfakewebcam" ];
> +
> +  meta = with lib; {
> +    description = "A library for writing RGB frames to a fake webcam device on Linux";
> +    homepage = "https://github.com/jremmons/pyfakewebcam";
> +    license = licenses.gpl3Plus;

Please inform the upstream about the licensing mismatch.
