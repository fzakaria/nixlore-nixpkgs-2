From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg 5.1.2
Date: Tue, 28 Mar 2023 12:43:19 +0000
Message-ID: <223454.c1486819414@nixpkgs.nixlore.dev>
In-Reply-To: <223454@nixpkgs.nixlore.dev>
References: <223454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223454#issuecomment-1486819414
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  programs.steam.enable = true;
  nixpkgs.config.packageOverrides = pkgs: {
    steam = pkgs.steam.override {
      extraPkgs = pkgs: [ pkgs.icu ];
    };
  };
```

That's how I configure Steam. I don't think I have any overlay affecting Steam further than this (I have Lanzaboote stuff and patches on top of nixpkgs which are unrelated I believe.)
