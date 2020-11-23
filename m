From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freac: init 1.1.3
Date: Mon, 23 Nov 2020 17:49:03 +0000
Message-ID: <104690.rc528888704@nixpkgs.nixlore.dev>
In-Reply-To: <104690.patch.1080893ca75a@nixpkgs.nixlore.dev>
References: <104690@nixpkgs.nixlore.dev> <104690.patch.1080893ca75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104690#discussion_r528888704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/freac/default.nix b/pkgs/applications/audio/freac/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "prefix=$(out)"
> +  ];
> +
> +  meta = with lib; {
> +    description = "The fre:ac audio converter project";
> +    license = licenses.gpl2Plus;
> +    homepage = "https://www.freac.org/";
> +    maintainers = [ maintainers.shamilton ];

```suggestion
    maintainers = with maintainers; [ shamilton ];
```
