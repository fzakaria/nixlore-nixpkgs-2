From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notsodeep: init at 2019.5.29
Date: Sun, 20 Dec 2020 13:29:42 +0000
Message-ID: <107254.rc546377421@nixpkgs.nixlore.dev>
In-Reply-To: <107254.patch.b4e6563868ea@nixpkgs.nixlore.dev>
References: <107254@nixpkgs.nixlore.dev> <107254.patch.b4e6563868ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107254#discussion_r546377421
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/notsodeep/default.nix b/pkgs/tools/networking/notsodeep/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    mkdir -p $out/bin
> +    cp notsodeep $out/bin
> +  '';
> +  meta = with lib; {
> +    description = "Active DPI circumvention utility for Linux";
> +    homepage = "https://github.com/farukuzun/notsodeep";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.damhiya ];

```suggestion
    maintainers = with maintainers; [ damhiya ];
```
