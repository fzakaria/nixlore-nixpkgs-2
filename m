From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}-unwrapped: init at 112.0b6
Date: Thu, 23 Mar 2023 15:02:16 +0000
Message-ID: <222701.rc1146337555@nixpkgs.nixlore.dev>
In-Reply-To: <222701.patch.8a5a08373f5a@nixpkgs.nixlore.dev>
References: <222701@nixpkgs.nixlore.dev> <222701.patch.8a5a08373f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222701#discussion_r1146337555
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -27,6 +27,62 @@ rec {
> [...]
> +    };
> +  };
> +
> +  firefox-devedition = buildMozillaMach rec {
> +    pname = "firefox-devedition";
> +    version = "112.0b5";
> +    applicationName = "Mozilla Firefox Developer Edition";
> +    branding = "aurora";

```suggestion
    branding = "browser/branding/aurora";
```
