From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.gvariant: make the tests really work
Date: Sat, 23 Sep 2023 05:21:48 +0000
Message-ID: <256743.rc1334924757@nixpkgs.nixlore.dev>
In-Reply-To: <256743.rc1334885553@nixpkgs.nixlore.dev>
References: <256743@nixpkgs.nixlore.dev> <256743.rc1334885553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256743#discussion_r1334924757
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/gvariant.nix b/lib/tests/modules/gvariant.nix
> @@ -1,44 +1,36 @@
> [...]
> +  };
>  
>    config = {
> -    examples = with gvariant;
> -      mkMerge [
> -        { bool = true; }
> +    examples = with lib.gvariant;
> +      lib.mkMerge [

I removed it. Maybe we can add some tests for mkMerge in the future.
