From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Sun, 15 Aug 2021 00:43:20 +0000
Message-ID: <133655.rc689009835@nixpkgs.nixlore.dev>
In-Reply-To: <133655.patch.9533cd493cd7@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev> <133655.patch.9533cd493cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#discussion_r689009835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kddockwidgets/default.nix b/pkgs/development/libraries/kddockwidgets/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ qtbase qtx11extras ];
> +
> +  meta = {
> +    description = "KDAB's Dock Widget Framework for Qt";
> +    homepage = "https://www.kdab.com/development-resources/qt-tools/kddockwidgets";
> +    license = with lib.licenses; [ gpl2Only gpl3Only ];
> +    maintainers = with lib.maintainers; [ _1000teslas ];

```suggestion
  meta = with lib; {
    description = "KDAB's Dock Widget Framework for Qt";
    homepage = "https://www.kdab.com/development-resources/qt-tools/kddockwidgets";
    license = with licenses; [ gpl2Only gpl3Only ];
    maintainers = with maintainers; [ _1000teslas ];
```
