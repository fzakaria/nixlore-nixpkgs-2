From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnec2c: init at 4.4.12
Date: Fri, 30 Dec 2022 21:20:29 +0000
Message-ID: <208365.rc1059522458@nixpkgs.nixlore.dev>
In-Reply-To: <208365.patch.bab5a9ca87e0@nixpkgs.nixlore.dev>
References: <208365@nixpkgs.nixlore.dev> <208365.patch.bab5a9ca87e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208365#discussion_r1059522458
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/xnec2c/default.nix b/pkgs/applications/science/physics/xnec2c/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ gtk3 openblas ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.xnec2c.org/";
> +    description = "Graphical antenna simulation";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ mvs ];
> +    platforms = platforms.unix;

I can not find a hint that is supposed to run on darwin.
```suggestion
    platforms = platforms.linux;
```
