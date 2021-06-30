From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Wed, 30 Jun 2021 00:33:13 +0000
Message-ID: <128440.rc661049857@nixpkgs.nixlore.dev>
In-Reply-To: <128440.patch.3d540f82930d@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev> <128440.patch.3d540f82930d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#discussion_r661049857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix b/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    icon = "ricochet-refresh";
> +    desktopName = "Ricochet Refresh";
> +    genericName = "Ricochet Refresh";
> +    categories = "Network;InstantMessaging;";
> +  };
> +
> +in stdenv.mkDerivation {
> +  name = "ricochet-refresh-${version}";

```suggestion
in stdenv.mkDerivation rec {
  pname = "ricochet-refresh";
  version = "3.0.10";
```
