From: "compguy284" <compguy284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: display fixed at 1024x768 on wayland
Date: Wed, 12 Apr 2023 07:49:40 +0000
Message-ID: <181186.c1504821904@nixpkgs.nixlore.dev>
In-Reply-To: <181186@nixpkgs.nixlore.dev>
References: <181186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181186#issuecomment-1504821904
X-GitHub-Login: compguy284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it has something to do with the qtile session file being in `share/xsessions` instead of `share/wayland-sessions`

this is what i get when i run `wlr-randr`
```
X11-1 "X11 output 1"
  Make: The X.Org Foundation
  Model: 11.0
  Serial: (null)
  Enabled: no
  Modes:
    0x0 px
```
