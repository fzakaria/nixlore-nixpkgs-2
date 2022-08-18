From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pencil: crash startup sway/wayland
Date: Thu, 18 Aug 2022 15:33:54 +0000
Message-ID: <187298.c1219639788@nixpkgs.nixlore.dev>
In-Reply-To: <187298@nixpkgs.nixlore.dev>
References: <187298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187298#issuecomment-1219639788
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce on NixOS 22.05 with GNOME (Wayland):

```
$ nix-shell -p pencil --run pencil
Hardware acceleration disabled for Linux.
Background web-printer started.
Shortcut main service started.
Shortcut: Super+F12 registered
[3964758:0818/173238.264068:FATAL:gpu_data_manager_impl_private.cc(894)] The display compositor is frequently crashing. Goodbye.
/tmp/nix-shell-3962786-0/rc: line 3: 3964758 Trace/breakpoint trap   (core dumped) pencil
```
