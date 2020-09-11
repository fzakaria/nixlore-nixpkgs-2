From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microserver: init at 0.1.8
Date: Fri, 11 Sep 2020 10:01:37 +0000
Message-ID: <97748.rc486941021@nixpkgs.nixlore.dev>
In-Reply-To: <97748.patch.4ed3c35fd9c0@nixpkgs.nixlore.dev>
References: <97748@nixpkgs.nixlore.dev> <97748.patch.4ed3c35fd9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97748#discussion_r486941021
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/microserver/default.nix b/pkgs/servers/microserver/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1i9689ra5jnmhkxabrx4zcp5f422w9ql9m4xzldqwmpnckm736v6";
> +  };
> +
> +  cargoSha256 = "0ldn7g154ncg0h10442p1kr4nmx63wbws74ywm6z64g8kvciv54m";
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/robertohuertasm/microserver;

Homepage should be quoted per https://github.com/NixOS/rfcs/pull/45.
```suggestion
    homepage = "https://github.com/robertohuertasm/microserver";
```
