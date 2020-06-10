From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.spidev: init at 3.5
Date: Wed, 10 Jun 2020 16:15:45 +0000
Message-ID: <90000.rc438248122@nixpkgs.nixlore.dev>
In-Reply-To: <90000.patch.cace0f76e4d0@nixpkgs.nixlore.dev>
References: <90000@nixpkgs.nixlore.dev> <90000.patch.cace0f76e4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90000#discussion_r438248122
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spidev/default.nix b/pkgs/development/python-modules/spidev/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  # package does not include tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "spidev" ];
> +
> +  meta = with lib; {
> +    homepage = "http://github.com/doceme/py-spidev";

Congratulations, you submitted the 90 thousandth PR, you win a minor suggestion:

```suggestion
    homepage = "https://github.com/doceme/py-spidev";
```
