From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: init at 3.8.0
Date: Mon, 21 Dec 2020 18:39:12 +0000
Message-ID: <99559.rc546866619@nixpkgs.nixlore.dev>
In-Reply-To: <99559.patch.6876b8b8d7d4@nixpkgs.nixlore.dev>
References: <99559@nixpkgs.nixlore.dev> <99559.patch.6876b8b8d7d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99559#discussion_r546866619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nzbhydra2/default.nix b/pkgs/servers/nzbhydra2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "nzbhydra2";
> +  version = "3.8.0";
> +
> +  src = fetchzip {
> +    url =
> +      "https://github.com/theotherp/${pname}/releases/download/v${version}/${pname}-${version}-linux.zip";
> +    sha512 =
> +      "1gybricq26hixr5cmw1iwyax7h17d0n5wqzhrx727xda1x35jfjp5ynjdkxzysbfhs1za6vy54bpm0sda4nkrh16p0xqnz3nsd4hvzh";

```suggestion
    url = "https://github.com/theotherp/${pname}/releases/download/v${version}/${pname}-${version}-linux.zip";
    sha512 = "1gybricq26hixr5cmw1iwyax7h17d0n5wqzhrx727xda1x35jfjp5ynjdkxzysbfhs1za6vy54bpm0sda4nkrh16p0xqnz3nsd4hvzh";
```
