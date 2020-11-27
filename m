From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removed msteen from the list of maintainers
Date: Fri, 27 Nov 2020 15:42:59 +0000
Message-ID: <105152.rc531669029@nixpkgs.nixlore.dev>
In-Reply-To: <105152.patch.b17dd104ece1@nixpkgs.nixlore.dev>
References: <105152@nixpkgs.nixlore.dev> <105152.patch.b17dd104ece1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105152#discussion_r531669029
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
> @@ -150,7 +150,7 @@ in stdenv.mkDerivation {
>      description = "A freeware web browser developed by Google";
>      homepage = "https://www.google.com/chrome/browser/";
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ primeos msteen ];
> +    maintainers = with maintainers; [ primeos ];
>      # Note from primeos: By updating Chromium I also update Google Chrome and
>      # will try to merge PRs and respond to issues but I'm not actually using
>      # Google Chrome. msteen is the actual user/maintainer.

```suggestion
    # Google Chrome.
```
