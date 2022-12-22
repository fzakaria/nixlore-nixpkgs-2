From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 22 Dec 2022 21:13:50 +0000
Message-ID: <207188.rc1055854923@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.7cb68c8fbcd6@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.7cb68c8fbcd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1055854923
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rkm-codes/default.nix b/pkgs/development/python-modules/rkm-codes/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  # tests require quantiphy import
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "QuantiPhy support for RKM codes";
> +    homepage = "https://nurdletech.com/linux-utilities/rkm_codes";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

See https://github.com/KenKundert/rkm_codes/blob/master/pyproject.toml#L14
