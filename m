From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purpur: init at 1.17.1r1428
Date: Sat, 22 Jan 2022 12:56:29 +0000
Message-ID: <150225.rc790140198@nixpkgs.nixlore.dev>
In-Reply-To: <150225.rc789058808@nixpkgs.nixlore.dev>
References: <150225@nixpkgs.nixlore.dev> <150225.rc789058808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150225#discussion_r790140198
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/purpur/default.nix b/pkgs/games/purpur/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "${version}r${build}";
> +
> +  src = fetchurl {
> +    url = "https://api.purpurmc.org/v2/purpur/${version}/${build}/download";
> +    sha256 = "0sjrj67bgkn7ivab36aifds337ps2jajwk9628ilyhlwm1i4l089";
> +  };
> +
> +  preferLocalBuild = true;

Ah, alright. Best to stay consistent i suppose.
