From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firefox: add more options
Date: Fri, 18 Nov 2022 02:14:17 +0000
Message-ID: <201033.rc1025920905@nixpkgs.nixlore.dev>
In-Reply-To: <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
References: <201033@nixpkgs.nixlore.dev> <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201033#discussion_r1025920905
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -49,42 +51,106 @@ in {
> [...]
> +      default = { };
> +    };
> +
> +    preferencesStatus = mkOption {
> +      description = mdDoc ''
> +        The status of `firefox.preferences`.
> +
> +        `status` can be "default", "locked", "user" or "clear"

```suggestion
        `status` can assume the following values:
```
