From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: 1.17.1r97 -> 1.17.1r399
Date: Fri, 10 Dec 2021 05:21:53 +0000
Message-ID: <149989.rc766345524@nixpkgs.nixlore.dev>
In-Reply-To: <149989.patch.53d7554d151c@nixpkgs.nixlore.dev>
References: <149989@nixpkgs.nixlore.dev> <149989.patch.53d7554d151c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149989#discussion_r766345524
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
> @@ -1,10 +1,10 @@
> [...]
>  let
>    mcVersion = "1.17.1";
> -  buildNum = "97";
> +  buildNum = "399";
>    jar = fetchurl {
>      url = "https://papermc.io/api/v1/paper/${mcVersion}/${buildNum}/download";
> -    sha256 = "sha256:0d7q6v5w872phcgkha7j5sxniqq9wqbh1jxdvyvy6d2jl74g1gzw";
> +    sha256 = "sha256-Vkvzp41nSsgoJLHcL846kHLf/yaehyNnNUqDq00G4nw=";

```suggestion
    sha256 = "01374201dkzrx28phy87wji7kzjwx8bpjzv85bjl6672ziskbmpd";
```

For some reason it wouldn't let me make one suggestion, I had to seperate them.
