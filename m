From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Wed, 12 Jul 2023 17:40:08 +0000
Message-ID: <242681.rc1261508093@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1259298105@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1259298105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1261508093
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      repo = "gi-crystal";
> +      rev = "refs/tags/v0.16.0";
> +      name = "gi-crystal";
> +      hash = "sha256-ij4U8BoSNHpkh5SmvoH5anGB/ZdvmC5zDwJCusR/s/c=";
> +    };
> +
> +  # project dependencies
> +  dependencies = [

My concernes have mostly been solved as far as I can see on a quick skim, I might take some more time after having had diner with family.

Though when I said to extract the `gi-crystal` dependency I meant into its own package/top-level attribute and then use that, this way the tool would be open to be used by other packages that might require it.

As I do not know the tool I can't say much about how senseful either approach is.

I just want to make it clear for an educated discussion what I meant and how it differs from what you did.

Also, as I am not quite used to crystal in nixpkgs, I'd be happy if someone with more experience would add another review.
