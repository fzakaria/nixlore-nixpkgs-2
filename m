From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firefox: add more options
Date: Thu, 17 Nov 2022 21:15:37 +0000
Message-ID: <201033.rc1025739863@nixpkgs.nixlore.dev>
In-Reply-To: <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
References: <201033@nixpkgs.nixlore.dev> <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201033#discussion_r1025739863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -49,42 +51,106 @@ in {
> [...]
> +    };
> +
> +    autoConfig = mkOption {
> +      description = mdDoc ''
> +        AutoConfig files can be used to set and lock preferences that are not covered
> +        by the policies.json for Mac and Linux. This method can be used to automatically
> +        change user preferences or prevent the end user from modifiying specific
> +        preferences by locking them.

Where would I find more information how to use this?
