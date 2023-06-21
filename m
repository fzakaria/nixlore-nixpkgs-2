From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Audacity` playback cursor doesn't get updated when running under Wayland
Date: Wed, 21 Jun 2023 08:19:42 +0000
Message-ID: <238910.c1600400957@nixpkgs.nixlore.dev>
In-Reply-To: <238910@nixpkgs.nixlore.dev>
References: <238910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238910#issuecomment-1600400957
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to change the derivation, in a way it will run audacity under X11 (using the workaround as default)?
```
Exec=env GDK_BACKEND=x11 audacity
```
