From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Sun, 03 Oct 2021 12:19:02 +0000
Message-ID: <140364.rc720820096@nixpkgs.nixlore.dev>
In-Reply-To: <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r720820096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -38,6 +38,20 @@ mapAliases ({
> [...]
> +  adoptopenjdk-hotspot-bin-14 = throw "AdoptOpenJDK 14 is no longer maintained"; # added 2021-10-03
> +  adoptopenjdk-jre-hotspot-bin-14 = throw "AdoptOpenJDK 14 is no longer maintained"; # added 2021-10-03
> +  adoptopenjdk-openj9-bin-14 = throw "AdoptOpenJDK 14 is no longer maintained"; # added 2021-10-03
> +  adoptopenjdk-jre-openj9-bin-14 = throw "AdoptOpenJDK 14 is no longer maintained"; # added 2021-10-03
> +  adoptopenjdk-hotspot-bin-13 = throw "AdoptOpenJDK 13 is no longer maintained"; # added 2021-10-03
> +  adoptopenjdk-jre-hotspot-bin-13 = throw "AdoptOpenJDK 13 is no longer maintained"; # added 2021-10-03
> +  adoptopenjdk-openj9-bin-13 = throw "AdoptOpenJDK 13 is no longer maintained"; # added 2021-10-03
> +  adoptopenjdk-jre-openj9-bin-13 = throw "AdoptOpenJDK 13 is no longer maintained"; # added 2021-10-03

We don't add aliases for all version variants otherwise the aliases file would be to big.
