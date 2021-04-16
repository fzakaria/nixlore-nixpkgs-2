From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Fri, 16 Apr 2021 18:57:17 +0000
Message-ID: <119628.rc615062183@nixpkgs.nixlore.dev>
In-Reply-To: <119628.patch.c437a1d64850@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev> <119628.patch.c437a1d64850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#discussion_r615062183
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smhi/default.nix b/pkgs/development/python-modules/smhi/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pythonImportsCheck = [ "smhi" ];
> +
> +  meta = with lib; {
> +    description = "Python library for accessing SMHI open forecast data";
> +    homepage = "https://github.com/joysoftware/pypi_smhi";
> +    changelog = "https://github.com/joysoftware/pypi_smhi/releases/tag/${version}";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ maintainers.ulrikstrid ];

```suggestion
    maintainers = with maintainers; [ ulrikstrid ];
```
