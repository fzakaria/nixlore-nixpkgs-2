From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-*: change binary name and desktop entry
Date: Thu, 08 Jun 2023 20:00:00 +0000
Message-ID: <235912.rc1223491995@nixpkgs.nixlore.dev>
In-Reply-To: <235912.patch.23b33e39cc33@nixpkgs.nixlore.dev>
References: <235912@nixpkgs.nixlore.dev> <235912.patch.23b33e39cc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235912#discussion_r1223491995
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30812,11 +30812,23 @@ with pkgs;
> [...]
> +  firefox-beta = wrapFirefox firefox-beta-unwrapped {
> +    nameSuffix = "-beta";
> +    desktopName = "Firefox Beta";
> +    wmClass = "firefox-beta";
> +  };
> +  firefox-devedition = wrapFirefox firefox-devedition-unwrapped {
> +    nameSuffix = "-devedition";
> +    desktopName = "Firefox DevEdition";

```suggestion
    desktopName = "Firefox Developer Edition";
```

https://www.mozilla.org/de/firefox/developer/
