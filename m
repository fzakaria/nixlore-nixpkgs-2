From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: compile schema
Date: Tue, 16 Aug 2022 14:00:20 +0000
Message-ID: <186965.rc946816472@nixpkgs.nixlore.dev>
In-Reply-To: <186965.patch.d14d17e0f103@nixpkgs.nixlore.dev>
References: <186965@nixpkgs.nixlore.dev> <186965.patch.d14d17e0f103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186965#discussion_r946816472
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaynotificationcenter/default.nix b/pkgs/applications/misc/swaynotificationcenter/default.nix
> @@ -1,22 +1,25 @@
>  { lib
>  , stdenv
>  , fetchFromGitHub
> +, wrapGAppsHook
> +

```suggestion
```
