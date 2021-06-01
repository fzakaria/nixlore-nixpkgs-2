From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.keras-tuner : init at 1.0.2
Date: Tue, 01 Jun 2021 12:56:19 +0000
Message-ID: <125202.rc643076852@nixpkgs.nixlore.dev>
In-Reply-To: <125202.patch.da96817564f1@nixpkgs.nixlore.dev>
References: <125202@nixpkgs.nixlore.dev> <125202.patch.da96817564f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125202#discussion_r643076852
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras-tuner/default.nix b/pkgs/development/python-modules/keras-tuner/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    tensorflow-tensorboard_2
> +  ];
> +  checkInputs = [
> +    pytest
> +  ];
> +  meta = {
> +    homepage = "https://keras-team.github.io/keras-tuner";
> +    description = "hyperparameter tuning for TensorFlow/Keras";

```suggestion
    description = "Hyperparameter tuning for TensorFlow/Keras";
```

see https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes
