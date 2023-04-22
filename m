From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toot: 0.34.1 -> 0.36.0
Date: Sat, 22 Apr 2023 23:30:36 +0000
Message-ID: <227688.rc1174479319@nixpkgs.nixlore.dev>
In-Reply-To: <227688.patch.84cb6616807b@nixpkgs.nixlore.dev>
References: <227688@nixpkgs.nixlore.dev> <227688.patch.84cb6616807b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227688#discussion_r1174479319
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo   = "toot";
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-5LTd3FPodYxMm4zZJsAfO0O1Y0AXUxaz+ZtEh6b5Etw=";
> +    sha256 = "sha256-gEQA9PASSKAMqulOaK8ynBXX7BdptY1uwdS1tOf3/Jc=";
>    };
>  
> -  nativeCheckInputs = with python3Packages; [ pytest ];
> +  checkInputs = with python3Packages; [ pytest ];

this seems to break the build
