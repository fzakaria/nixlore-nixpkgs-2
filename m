From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: 2.1.48 -> 2.1.49
Date: Fri, 05 Feb 2021 14:10:19 +0000
Message-ID: <112020.rc570992621@nixpkgs.nixlore.dev>
In-Reply-To: <112020.rc570934517@nixpkgs.nixlore.dev>
References: <112020@nixpkgs.nixlore.dev> <112020.rc570934517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112020#discussion_r570992621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/mailcap/default.nix b/pkgs/data/misc/mailcap/default.nix
> @@ -1,23 +1,23 @@
> [...]
> -  sha256 = "08d0avz8971hkggd60dk9yyd14izz24yag3prpfafbvm670jlmqg";
> +  sha256 = "1nl6zv6lwjyg85m7ffxlfy9gmhicg76l7iiy3qnn2vhkmaxipmcy";
>  
>    postFetch = ''
>      tar -xavf $downloadedFile --strip-components=1
>      substituteInPlace mailcap --replace "/usr/bin/" ""
> -    gzip mailcap.4
> +    gzip mailcap.5

```suggestion
```
