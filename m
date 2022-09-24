From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.energyflow: init at 1.3.2
Date: Sat, 24 Sep 2022 20:32:27 +0000
Message-ID: <192781.rc979313788@nixpkgs.nixlore.dev>
In-Reply-To: <192781.patch.4d213f68566c@nixpkgs.nixlore.dev>
References: <192781@nixpkgs.nixlore.dev> <192781.patch.4d213f68566c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192781#discussion_r979313788
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/energyflow/default.nix b/pkgs/development/python-modules/energyflow/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "EnergyFlow";
> +  version = "1.3.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "e153d71a8f682956cbfa3ec6f19d5786c9bf30728f7fba2089851a16b687856e";
> +  };
> +

```suggestion
  nativeBuildInputs = [
    pytest-runner
  ];
  
```
