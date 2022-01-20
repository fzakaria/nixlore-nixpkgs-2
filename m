From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.co2signal: init at 0.4.2
Date: Thu, 20 Jan 2022 13:07:44 +0000
Message-ID: <155848.rc788745834@nixpkgs.nixlore.dev>
In-Reply-To: <155848.patch.fa3190a16cc0@nixpkgs.nixlore.dev>
References: <155848@nixpkgs.nixlore.dev> <155848.patch.fa3190a16cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155848#discussion_r788745834
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/co2signal/default.nix b/pkgs/development/python-modules/co2signal/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  pythonImportsCheck = [ "CO2Signal" ];
> +
> +  meta = with lib; {
> +    description = "A package to access the co2signal API ";

```suggestion
    description = "A package to access the CO2 Signal API";
```
