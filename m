From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-check: 0.3.9 -> 1.0.1, staticjinja: 0.4.0 -> 1.0.3
Date: Mon, 25 Jan 2021 14:26:28 +0000
Message-ID: <110776.rc563762183@nixpkgs.nixlore.dev>
In-Reply-To: <110776.patch.0af347320c08@nixpkgs.nixlore.dev>
References: <110776@nixpkgs.nixlore.dev> <110776.patch.0af347320c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110776#discussion_r563762183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-check/default.nix b/pkgs/development/python-modules/pytest-check/default.nix
> @@ -7,15 +7,14 @@
> [...]
>    src = fetchPypi {
>      pname = "pytest_check";
>      inherit version;
> -    sha256 = "0asrrz0fgk6wqffsz1ffd6z9xyw314fwh5bwjzcq75w8w1g4ass9";
> +    sha256 = "1i01i5ab06ic11na13gcacrlcs2ab6rmaii0yz0x06z5ynnljn6s";
>    };
>  
> -  propagatedBuildInputs = [ pytest ];

Please remove pytest from inputs.
