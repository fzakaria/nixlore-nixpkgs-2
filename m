From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yalesmartalarmclient: init at 0.3.1
Date: Sat, 20 Feb 2021 15:17:09 +0000
Message-ID: <113791.rc579669417@nixpkgs.nixlore.dev>
In-Reply-To: <113791.patch.def775866f61@nixpkgs.nixlore.dev>
References: <113791@nixpkgs.nixlore.dev> <113791.patch.def775866f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113791#discussion_r579669417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yalesmartalarmclient/default.nix b/pkgs/development/python-modules/yalesmartalarmclient/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "yale-smart-alarm-client";
> +    rev = "v${version}";
> +    sha256 = "0fscp9n66h8a8khvjs2rjgm95xsdckpknadnyxqdmhw3hlj0aw6h";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # Projec has no tests

```suggestion
  # Project has no tests
```
