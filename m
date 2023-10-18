From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-mclk: init at v0.2.3
Date: Wed, 18 Oct 2023 20:50:25 +0000
Message-ID: <241874.rc1364520274@nixpkgs.nixlore.dev>
In-Reply-To: <241874.patch.45235fe2df8d@nixpkgs.nixlore.dev>
References: <241874@nixpkgs.nixlore.dev> <241874.patch.45235fe2df8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241874#discussion_r1364520274
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/x42-mclk/default.nix b/pkgs/applications/audio/x42-mclk/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "MIDI Clock Generator lv2 plugin by Robin Gareus.";

```suggestion
    description = "MIDI Clock Generator lv2 plugin by Robin Gareus";
```
