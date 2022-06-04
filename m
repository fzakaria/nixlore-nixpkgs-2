From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaysettings: init at 0.3.0
Date: Sat, 04 Jun 2022 16:24:15 +0000
Message-ID: <175197.rc889590103@nixpkgs.nixlore.dev>
In-Reply-To: <175197.r995929295@nixpkgs.nixlore.dev>
References: <175197@nixpkgs.nixlore.dev> <175197.r995929295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175197#discussion_r889590103
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/swaysettings/default.nix b/pkgs/tools/system/swaysettings/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  meta = with pkgs.lib; {
> +    description = "A GUI for configuring your sway desktop";
> +    longDescription = ''
> +      Sway settings enables configuring parts of a sway desktop environment
> +      such as application or icons themes.
> +    '';
> +    homepage = "https://github.com/ErikReider/SwaySettings";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

`gpl3` is deprecated. Use `gpl3Plus` or `gpl3Only` accordingly.
