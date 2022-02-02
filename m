From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 02 Feb 2022 13:39:54 +0000
Message-ID: <141883.rc797615926@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.37741fd65c1e@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.37741fd65c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r797615926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvg-headers/default.nix b/pkgs/development/libraries/openvg-headers/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "OpenVG Header files and API registry";
> +    homepage    = "https://www.khronos.org/registry/OpenVG/";
> +    platforms   = platforms.linux;
> +    license     = licenses.asl20; # assume same license as vulkan-headers
> +    #maintainers = [ maintainers.ralith ];

```suggestion
    maintainers = [ maintainers.ralith ];
```
