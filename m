From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.crc: init at 4.2.0
Date: Thu, 11 May 2023 00:00:41 +0000
Message-ID: <231156.rc1190486916@nixpkgs.nixlore.dev>
In-Reply-To: <231156.patch.8d311b355dfb@nixpkgs.nixlore.dev>
References: <231156@nixpkgs.nixlore.dev> <231156.patch.8d311b355dfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231156#discussion_r1190486916
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crc/default.nix b/pkgs/development/python-modules/crc/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-W1ElEk1127TSXsEHvaU/32zapdY8dH82CWdBNY9r2j4=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Python module for calculating and verifying predefined & custom CRC's";

```suggestion
    changelog = "https://github.com/Nicoretti/crc/releases/tag/${version}";
    description = "Python module for calculating and verifying predefined & custom CRC's";
```

Please add a changelog pattern, helps with generating links in automated updates.
