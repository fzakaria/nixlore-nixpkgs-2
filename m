From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {partition-manager,libsForQt5.kpmcore}: 3.3.1 -> 4.2.0 and fix build
Date: Thu, 04 Mar 2021 01:43:03 +0000
Message-ID: <114016.rc586959201@nixpkgs.nixlore.dev>
In-Reply-To: <114016.patch.2e024cb867c5@nixpkgs.nixlore.dev>
References: <114016@nixpkgs.nixlore.dev> <114016.patch.2e024cb867c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114016#discussion_r586959201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kpmcore/default.nix b/pkgs/development/libraries/kpmcore/default.nix
> @@ -1,33 +1,49 @@
> [...]
>    meta = with lib; {
> -    maintainers = with lib.maintainers; [ peterhoeg ];
> +    description = "KDE Partition Manager core library";
> +    homepage = "https://invent.kde.org/system/kpmcore";
> +    license = with licenses; [ cc-by-40 cc0 gpl3Plus mit ];
> +    maintainers = with lib.maintainers; [ peterhoeg oxalica ];
>      # The build requires at least Qt 5.14:
>      broken = lib.versionOlder qtbase.version "5.14";

```suggestion
    broken = versionOlder qtbase.version "5.14";
```
