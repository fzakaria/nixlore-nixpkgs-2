From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sun, 02 Oct 2022 13:50:35 +0000
Message-ID: <182405.rc985242931@nixpkgs.nixlore.dev>
In-Reply-To: <182405.patch.ff81b059498d@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.patch.ff81b059498d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r985242931
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    libadwaita
> +    sqlite
> +  ];
> +
> +  meta = with lib; {
> +    description = "Track your time without being tracked";
> +    homepage = "https://github.com/lakoliu/Furtherance";
> +    license = licenses.gpl3Only;

This does not seem to be the case: https://github.com/lakoliu/Furtherance/blob/ec40d1db829b829a42e0d45af499b925b59fc983/data/com.lakoliu.Furtherance.appdata.xml.in#L11
