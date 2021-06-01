From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Tue, 01 Jun 2021 18:23:30 +0000
Message-ID: <125156.rc643381904@nixpkgs.nixlore.dev>
In-Reply-To: <125156@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r643381904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kweather/default.nix b/pkgs/applications/misc/kweather/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "kweather";
> +  version = "0.4";
> +
> +  src = fetchFromGitLab {
> +    domain = "invent.kde.org";
> +    owner = "plasma-mobile";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
