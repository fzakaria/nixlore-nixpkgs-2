From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 29 Jul 2022 11:17:58 +0000
Message-ID: <176557.rc933130214@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc890260115@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc890260115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r933130214
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
> @@ -0,0 +1,132 @@
> [...]
> +          matrix.pill.value.red = { config, ... }: {
> +            defaults.networking.domain = "wonderland.example.com";
> +          };
> +        ```
> +
> +        you test in wonderland, and I show you how deep the rabbit hole goes...
> +
> +        Remember, all I'm offering is the multiverse... Follow me...

I agree. I already felt it was on the edge of acceptable, but you're absolutely right about the biases. Thank you for reminding me!
In a way it was also "hiding" the fact that that part of the documentation was rather incomplete. 

I haven't rebased it away, so you'll still be able to find it. (`Remove movie references`; hash might change)
