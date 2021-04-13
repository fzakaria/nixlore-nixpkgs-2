From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] methane: init at 2.0.1
Date: Tue, 13 Apr 2021 13:40:40 +0000
Message-ID: <118377.rc612457342@nixpkgs.nixlore.dev>
In-Reply-To: <118377.rc612451479@nixpkgs.nixlore.dev>
References: <118377@nixpkgs.nixlore.dev> <118377.rc612451479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118377#discussion_r612457342
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clanlib/default.nix b/pkgs/development/libraries/clanlib/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    xlibsWrapper
> +    alsaLib
> +    libXrender
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sphair/ClanLib";
> +    description = "ClanLib is a cross platform toolkit library with a primary focus on game creation.";

[The suggested description still isn't correct.](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes)
> - `meta.description` should:
> …
>   - **Not start with the package name.**
```suggestion
    description = "Cross platform toolkit library with a primary focus on game creation";
```
