From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borg-sans-mono: init at 0.2.0
Date: Tue, 15 Mar 2022 09:15:18 +0000
Message-ID: <164177.rc826739811@nixpkgs.nixlore.dev>
In-Reply-To: <164177.patch.ae3cb6ac7012@nixpkgs.nixlore.dev>
References: <164177@nixpkgs.nixlore.dev> <164177.patch.ae3cb6ac7012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164177#discussion_r826739811
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/borg-sans-mono/default.nix b/pkgs/data/fonts/borg-sans-mono/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  postFetch = ''
> +    mkdir -p $out/share/fonts
> +    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
> +  '';
> +
> +  meta = with lib; {
> +    description = "Droid Sans Mono Slashed + Hasklig-style ligatures!";

```suggestion
    description = "Droid Sans Mono Slashed + Hasklig-style ligatures";
```

contributing guidance doesn't want descriptions ending with `.`, I think that extends to other punctuation
