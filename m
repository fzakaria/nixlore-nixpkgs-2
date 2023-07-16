From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-youtube: init at 0.9.0
Date: Sun, 16 Jul 2023 22:12:33 +0000
Message-ID: <242567.rc1264754814@nixpkgs.nixlore.dev>
In-Reply-To: <242567.patch.1ea6bd071f9f@nixpkgs.nixlore.dev>
References: <242567@nixpkgs.nixlore.dev> <242567.patch.1ea6bd071f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242567#discussion_r1264754814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-youtube/default.nix b/pkgs/development/python-modules/python-youtube/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      python3.10-python-youtube> E       AssertionError: 8087 != '8087'
> +      python3.10-python-youtube> tests/models/test_videos.py:76: AssertionError
> +    */
> +    "testVideoStatistics"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple Python wrapper around for YouTube Data API :sparkles: :cake: :sparkles";

```suggestion
    description = "A simple Python wrapper around for YouTube Data API";
```
