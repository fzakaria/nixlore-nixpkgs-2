From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cardinal: Cannot save or export patch
Date: Sun, 12 Mar 2023 20:26:31 +0000
Message-ID: <209754.c1465291944@nixpkgs.nixlore.dev>
In-Reply-To: <209754@nixpkgs.nixlore.dev>
References: <209754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209754#issuecomment-1465291944
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me:
```nix
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };
```
