From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyfakewebcam: init at 0.1.0
Date: Tue, 27 Jul 2021 08:44:50 +0000
Message-ID: <131617.rc677246550@nixpkgs.nixlore.dev>
In-Reply-To: <131617.patch.656524c41608@nixpkgs.nixlore.dev>
References: <131617@nixpkgs.nixlore.dev> <131617.patch.656524c41608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131617#discussion_r677246550
X-GitHub-Login: fabaff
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

The [License file](https://github.com/jremmons/pyfakewebcam/blob/master/LICENSE.txt) says LGPLv3.

```suggestion
    license = licenses.lgpl3Only;
```
