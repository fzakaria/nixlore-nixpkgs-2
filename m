From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] miniflux: 2.0.46 -> 2.0.47
Date: Wed, 23 Aug 2023 11:50:00 +0000
Message-ID: <250948.rc1302899596@nixpkgs.nixlore.dev>
In-Reply-To: <250948.patch.8702c1a9dcff@nixpkgs.nixlore.dev>
References: <250948@nixpkgs.nixlore.dev> <250948.patch.8702c1a9dcff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250948#discussion_r1302899596
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
> @@ -11,7 +11,7 @@ in buildGoModule {
>      owner = pname;
>      repo = "v2";
>      rev = version;
> -    sha256 = "sha256-a27eKOhW2vHmPktLgqHKqiwtC9T6GRwnOeNReeMsaeM=";
> +    sha256 = "sha256-SJw9C6s2JaI2AOVDazn1+N23Yp+Ul5P239tdAzXOxv4=";
>    };
>  
>    vendorHash = "sha256-Oe7el4tE/gwI6qL/fjJgnv1jbNSKrCnq1nBq+dD7Gik=";

```suggestion
  vendorHash = "sha256-t1wFxXws3411/ZVNF6D4g7hDCSbmpCJhh8JCJ4QJdn4=";
```
