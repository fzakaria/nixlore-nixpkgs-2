From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Tue, 27 Dec 2022 15:36:34 +0000
Message-ID: <207534.rc1057748560@nixpkgs.nixlore.dev>
In-Reply-To: <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1057748560
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Compositor and display server used by Canonical";
> +    homepage = "https://github.com/MirServer/mir";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ onny ];
> +  };

https://discourse.ubuntu.com/t/mir-graphics-support/13185#heading--summary-mir-graphics-platforms
![Bildschirmfoto von 2022-12-27 14-42-40](https://user-images.githubusercontent.com/23431373/209675323-c1675669-99e0-4520-bf9b-8b1ce91009e8.png)

I think all these platforms boil down to Linux-only, more or less?

```suggestion
    platforms = platforms.linux;
  };
```
