From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Mon, 18 Sep 2023 06:47:58 +0000
Message-ID: <255675.c1722837340@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#issuecomment-1722837340
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some amount of the following is also necessary to have full dolphin functionality. I sourced these from the kde options somewhere.

```nix
    libsForQt5.dolphin-plugins
    libsForQt5.kio-extras
    libsForQt5.kdegraphics-thumbnailers
```
