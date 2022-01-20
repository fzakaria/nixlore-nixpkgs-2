From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purpur: init at 1.17.1r1428
Date: Thu, 20 Jan 2022 18:48:32 +0000
Message-ID: <150225.rc789058808@nixpkgs.nixlore.dev>
In-Reply-To: <150225.patch.e54ce2616e86@nixpkgs.nixlore.dev>
References: <150225@nixpkgs.nixlore.dev> <150225.patch.e54ce2616e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150225#discussion_r789058808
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

Why is this done?
