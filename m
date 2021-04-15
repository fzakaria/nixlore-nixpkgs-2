From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] methane: init at 2.0.1
Date: Thu, 15 Apr 2021 16:13:58 +0000
Message-ID: <118377.rc614207655@nixpkgs.nixlore.dev>
In-Reply-To: <118377.patch.55dc257d9f36@nixpkgs.nixlore.dev>
References: <118377@nixpkgs.nixlore.dev> <118377.patch.55dc257d9f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118377#discussion_r614207655
X-GitHub-Login: SuperSandro2000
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

```suggestion
    platforms = [ "x86_64-linux" ];
```
