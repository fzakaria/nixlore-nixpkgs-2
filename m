From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bottombar: init at 1.0
Date: Wed, 28 Jun 2023 14:33:35 +0000
Message-ID: <240337.rc1245322741@nixpkgs.nixlore.dev>
In-Reply-To: <240337.patch.2f6f50e8e711@nixpkgs.nixlore.dev>
References: <240337@nixpkgs.nixlore.dev> <240337.patch.2f6f50e8e711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240337#discussion_r1245322741
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bottombar/default.nix b/pkgs/development/python-modules/bottombar/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  # The package only has some "interactive" tests where a user must check for
> +  # the correct output and hit enter after every check
> +  pythonImportsCheck = [
> +    "bottombar"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    changelog = "https://github.com/evalf/bottombar/releases/tag/v${version}";
```
