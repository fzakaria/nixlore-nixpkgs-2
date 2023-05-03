From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sabnzbd: 3.7.2 -> 4.0.1
Date: Wed, 03 May 2023 10:27:11 +0000
Message-ID: <229573.rc1183508575@nixpkgs.nixlore.dev>
In-Reply-To: <229573.patch.30128e99002c@nixpkgs.nixlore.dev>
References: <229573@nixpkgs.nixlore.dev> <229573.patch.30128e99002c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229573#discussion_r1183508575
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sabctools/default.nix b/pkgs/development/python-modules/sabctools/default.nix
> @@ -5,28 +5,28 @@
> [...]
>  
>    meta = with lib; {
> -    description = "yEnc Decoding for Python 3";
> -    homepage = "https://github.com/sabnzbd/sabyenc/";
> -    license = licenses.lgpl3Plus;
> +    description = "C implementations of functions for use within SABnzbd";
> +    homepage = "https://github.com/sabnzbd/sabctools";
> +    license = licenses.gpl3Plus;

```suggestion
    license = licenses.gpl2Plus;
```

via https://github.com/sabnzbd/sabctools/blob/master/setup.py#L357
