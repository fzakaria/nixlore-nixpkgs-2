From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 23:05:03 +0000
Message-ID: <176557.rc932742878@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc890260115@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc890260115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932742878
X-GitHub-Login: fricklerhandwerk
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

This is all fun, but should rather go to your personal blog post or whatever material targeted to a select audience. Literally everyone outside the western cultural circle in their mid-30s will be completely thrown off. And possibly pissed to have to filter out what matters if they just want to get their job done.

Please, please, please, do not use cultural homages and idioms in open source software! They only entrench all the social biases we already have  in the community.

(I'd love to see it kept in the Git history though, because it *is* funny if you understand it!)
