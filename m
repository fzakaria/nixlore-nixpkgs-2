From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viber: 13.3.1.22 -> 16.1.0.37
Date: Fri, 19 Nov 2021 14:19:03 +0000
Message-ID: <146492.rc753226871@nixpkgs.nixlore.dev>
In-Reply-To: <146492.patch.3e913ac64c17@nixpkgs.nixlore.dev>
References: <146492@nixpkgs.nixlore.dev> <146492.patch.3e913ac64c17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146492#discussion_r753226871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -6,12 +6,12 @@
> [...]
> -  version = "13.3.1.22";
> +  version = "16.1.0.37";
>  
>    src = fetchurl {
>      # Official link: https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb
> -    url = "http://web.archive.org/web/20210602004133/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
> -    sha256 = "0rs26x0lycavybn6k1hbb5kzms0zzcmxlrmi4g8k7vyafj6s8dqh";
> +    url = "https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";

```suggestion
    url = "https://web.archive.org/web/20211119123858/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
```
we wabt stable URLs
