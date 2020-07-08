From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brasero: displays generinc icon when Alt-Tab'ing in Gnome
Date: Wed, 08 Jul 2020 07:39:49 +0000
Message-ID: <92585.c655346910@nixpkgs.nixlore.dev>
In-Reply-To: <92585@nixpkgs.nixlore.dev>
References: <92585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92585#issuecomment-655346910
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the installation:
```
environment.systemPackages = with pkgs; [
     #(other packages ommited)
     brasero
];
```
I run the app from the gnome menus... usually searching it by name in Activities overview. I just tested starting brasero from a cli and it still has the same generic icon.
