From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] methane: init at 2.0.1
Date: Thu, 15 Apr 2021 17:55:59 +0000
Message-ID: <118377.rc614279664@nixpkgs.nixlore.dev>
In-Reply-To: <118377.rc614207655@nixpkgs.nixlore.dev>
References: <118377@nixpkgs.nixlore.dev> <118377.rc614207655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118377#discussion_r614279664
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clanlib/default.nix b/pkgs/development/libraries/clanlib/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sphair/ClanLib";
> +    description = "A cross platform toolkit library with a primary focus on game creation";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nixinator ];
> +    platforms = platforms.x86_64-linux;

A lot of packages seem to use `platforms.x86_64-linux`, what is the benefit of setting it as a string instead? Do you have any examples of `platforms.x86_64-linux` causing trouble? I'm quite interested in the semantics of this :smile:
