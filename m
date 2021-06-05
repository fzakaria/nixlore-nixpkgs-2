From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.keras-tuner : init at 1.0.2
Date: Sat, 05 Jun 2021 14:45:08 +0000
Message-ID: <125202.rc645999075@nixpkgs.nixlore.dev>
In-Reply-To: <125202.patch.da96817564f1@nixpkgs.nixlore.dev>
References: <125202@nixpkgs.nixlore.dev> <125202.patch.da96817564f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125202#discussion_r645999075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras-tuner/default.nix b/pkgs/development/python-modules/keras-tuner/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    terminaltables
> +    tensorflow_2
> +    tensorflow-tensorboard_2
> +  ];
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +  meta = with lib; {

```suggestion
  ];

  checkInputs = [
    pytestCheckHook
  ];

  meta = with lib; {
```
