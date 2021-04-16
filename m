From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Fri, 16 Apr 2021 18:54:45 +0000
Message-ID: <119628.rc615060831@nixpkgs.nixlore.dev>
In-Reply-To: <119628.patch.3c80ccae5761@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev> <119628.patch.3c80ccae5761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#discussion_r615060831
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmartthings/default.nix b/pkgs/development/python-modules/pysmartthings/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pythonImportsCheck = [ "pysmartthings" ];
> +
> +  meta = with lib; {
> +    description = "A python library for interacting with the SmartThings cloud API build with asyncio and aiohttp";
> +    homepage = "https://github.com/andrewsayre/pysmartthings";
> +    changelog = "https://github.com/andrewsayre/pysmartthings/releases/tag/${version}";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ maintainers.ulrikstrid ];

```suggestion
    maintainers = with maintainers; [ ulrikstrid ];
```
