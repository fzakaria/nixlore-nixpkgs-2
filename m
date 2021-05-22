From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cocotb: 1.5.1 -> 1.5.2
Date: Sat, 22 May 2021 02:06:27 +0000
Message-ID: <116168.rc637339204@nixpkgs.nixlore.dev>
In-Reply-To: <116168.patch.ff555e8f887d@nixpkgs.nixlore.dev>
References: <116168@nixpkgs.nixlore.dev> <116168.patch.ff555e8f887d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116168#discussion_r637339204
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb-bus/default.nix b/pkgs/development/python-modules/cocotb-bus/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.1.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "cc9b0bb00c95061a67f650caf96e3a294bb74ef437124dea456dd9e2a9431854";
> +  };
> +
> +  buildInputs = [ cocotb ];

python packages should be propagated
```suggestion
  propagatedBuildInputs = [ cocotb ];
```
