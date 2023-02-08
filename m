From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Wed, 08 Feb 2023 23:25:11 +0000
Message-ID: <215175.rc1100787721@nixpkgs.nixlore.dev>
In-Reply-To: <215175.patch.dbb8adabcb33@nixpkgs.nixlore.dev>
References: <215175@nixpkgs.nixlore.dev> <215175.patch.dbb8adabcb33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215175#discussion_r1100787721
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -23,6 +23,15 @@
>    "noannoyance@sindex.com" = "noannoyance";
>    "noannoyance@daase.net" = "noannoyance-2";
>  
> +  "clipboard-indicator@tudmotu.com" = "clipboard-indicator";
> +  "clipboard-indicator@Dieg0Js.github.io" = "clipboard-indicator-2";
> +
> +  "KeepAwake@jepfa.de" = "keep-awake";
> +  "awake@vixalien.com" = "keep-awake-2";

```suggestion
  "awake@vixalien.com" = null;
```

"[DEPRECATED: Use "Caffeine" instead]"
