From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virt-Manager stopped working after update when using sway
Date: Mon, 26 Dec 2022 06:56:44 +0000
Message-ID: <207496.c1364940915@nixpkgs.nixlore.dev>
In-Reply-To: <207496@nixpkgs.nixlore.dev>
References: <207496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207496#issuecomment-1364940915
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I'm sorry i bothered you it was just me being dumb. For some reason virt-manager throws the before mentioned errors when not having a gtk-cursor theme installed. For anyone finding this issue in the future when using home-manager set:
```
home.pointerCursor.gtk.enable = true;
```
