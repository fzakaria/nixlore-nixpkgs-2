From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk settings not respected in plasma wayland session
Date: Sun, 16 Jan 2022 20:19:50 +0000
Message-ID: <152914.c1013945215@nixpkgs.nixlore.dev>
In-Reply-To: <152914@nixpkgs.nixlore.dev>
References: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914#issuecomment-1013945215
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> It is probably better to open a separate issue about GTK 3-based apps.

I suspect  that there is the same underlying problem: on wayland gtk{3,4} apps do not take the correct gtk setting from the theme

> And for Firefox, do you perhaps set `GTK_USE_PORTAL=1`? With that enabled, the file chooser will be displayed by a different process, which might be running in a scope that does not include your session’s environment.

Yes but I was not talking about the file chooser

![immagine](https://user-images.githubusercontent.com/6931743/149676441-d496527c-31f6-46c8-9b31-1c821f1e81d2.png)
