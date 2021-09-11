From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: embeddedd browser not working with latest update
Date: Sat, 11 Sep 2021 01:15:06 +0000
Message-ID: <137279.c917311661@nixpkgs.nixlore.dev>
In-Reply-To: <137279@nixpkgs.nixlore.dev>
References: <137279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137279#issuecomment-917311661
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
(steam.override {
      extraPkgs = pkgs: with pkgs; [ pango harfbuzz libthai ];
    })
```
Put this in your environment to work around the issue.
