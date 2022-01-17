From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: new package and service
Date: Mon, 17 Jan 2022 12:41:30 +0000
Message-ID: <155252.rc785967763@nixpkgs.nixlore.dev>
In-Reply-To: <155252.rc785487591@nixpkgs.nixlore.dev>
References: <155252@nixpkgs.nixlore.dev> <155252.rc785487591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155252#discussion_r785967763
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/ethercalc/default.nix b/pkgs/servers/web-apps/ethercalc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  ethercalc = lib.head (lib.attrValues nodePackages);
> +
> +  combined = ethercalc.override {
> +    meta = with lib; {
> +      description = "Online collaborative spreadsheet";
> +      license = licenses.free;

Okay, will do so in incoming force push :-) (I'm just slightly worried that people might misunderstand the list of licenses as "I have the option" (like with many GPLv2+ licensed software, where I as a user can choose which version to use) instead of "all of those licenses apply, each to different files".)
