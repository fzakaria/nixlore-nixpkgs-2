From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatotray: init at 3.3
Date: Mon, 22 Mar 2021 13:38:40 +0000
Message-ID: <117224.rc598722079@nixpkgs.nixlore.dev>
In-Reply-To: <117224.patch.3d565d39df75@nixpkgs.nixlore.dev>
References: <117224@nixpkgs.nixlore.dev> <117224.patch.3d565d39df75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117224#discussion_r598722079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gatotray/default.nix b/pkgs/tools/system/gatotray/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = {
> +    description = "A lightweight graphical system tray CPU monitor";
> +    homepage = "https://github.com/gatopeich/gatotray";
> +    license = lib.licenses.cc-by-30;
> +    maintainers = [ lib.maintainers.timor ];
> +    platforms = lib.platforms.linux;
> +  };

```suggestion
  meta = with lib; {
    description = "A lightweight graphical system tray CPU monitor";
    homepage = "https://github.com/gatopeich/gatotray";
    license = licenses.cc-by-30;
    maintainers = [ maintainers.timor ];
    platforms = platforms.linux;
  };
```
