From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] home-assistant: 2023.2.5 -> 2023.3.0
Date: Thu, 02 Mar 2023 19:34:05 +0000
Message-ID: <219095.rc1123612497@nixpkgs.nixlore.dev>
In-Reply-To: <219095.patch.dab946e350e7@nixpkgs.nixlore.dev>
References: <219095@nixpkgs.nixlore.dev> <219095.patch.dab946e350e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219095#discussion_r1123612497
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-otbr-api/default.nix b/pkgs/development/python-modules/python-otbr-api/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "python_otbr_api"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Library for the Open Thread Border Router";
> +    homepage = "https://github.com/home-assistant-libs/python-otbr-api";
> +    changelog = "https://github.com/home-assistant-libs/python-otbr-api/releases/tag/${version}";
> +    license = with licenses; [ mit ];

```suggestion
    license = with licenses.mit;
```
