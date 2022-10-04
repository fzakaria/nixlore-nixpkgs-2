From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elk6: remove
Date: Tue, 04 Oct 2022 13:44:33 +0000
Message-ID: <194420.rc986886186@nixpkgs.nixlore.dev>
In-Reply-To: <194420.patch.3acb3d73ae12@nixpkgs.nixlore.dev>
References: <194420@nixpkgs.nixlore.dev> <194420.patch.3acb3d73ae12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194420#discussion_r986886186
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6177,36 +6171,20 @@ with pkgs;
> [...]
>    elasticsearch7 = callPackage ../servers/search/elasticsearch/7.x.nix {
>      util-linux = util-linuxMinimal;
>      jre_headless = jdk11_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
>    };
> -  elasticsearch = elasticsearch6;
> -  elasticsearch-oss = elasticsearch6-oss;
> +  elasticsearch = elasticsearch7;
> +  elasticsearch-oss = elasticsearch7-oss;

This seems to point nowhere and 7.x does not seem to have the `enableUnfree` knob and is unfree by default.
