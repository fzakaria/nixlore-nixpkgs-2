From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyjnius: init at 1.4.0
Date: Fri, 10 Jun 2022 20:06:45 +0000
Message-ID: <177170.rc894855385@nixpkgs.nixlore.dev>
In-Reply-To: <177170.patch.dbd69e7feda4@nixpkgs.nixlore.dev>
References: <177170@nixpkgs.nixlore.dev> <177170.patch.dbd69e7feda4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177170#discussion_r894855385
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjnius/default.nix b/pkgs/development/python-modules/pyjnius/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ jdk cython ];
> +
> +  pythonImportsCheck = [ "jnius" ];
> +
> +  meta = with lib; {
> +    description = "A Python module to access Java classes as Python classes using the Java Native Interface (JNI).";

```suggestion
    description = "A Python module to access Java classes as Python classes using the Java Native Interface (JNI)";
```
