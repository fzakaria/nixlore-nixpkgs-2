From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Fri, 24 Dec 2021 14:34:16 +0000
Message-ID: <150771.rc775030038@nixpkgs.nixlore.dev>
In-Reply-To: <150771.r839940632@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.r839940632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r775030038
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -123,6 +123,55 @@ rec {
> [...]
> +
> +      singleAtom = nullOr (oneOf [
> +        bool
> +        int
> +        float
> +        str
> +      ]) // {
> +        description = "atom (null, bool, int, float or string)";

```suggestion
        description = "atom (string, bool, int, null or float)";
```

In presumable order of likelihood.
