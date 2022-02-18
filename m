From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Fri, 18 Feb 2022 10:33:21 +0000
Message-ID: <160462.c1044297206@nixpkgs.nixlore.dev>
In-Reply-To: <160462@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#issuecomment-1044297206
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a fair and valid point you raise. For the sake of my own understanding though (and honestly not for the sake of arguing for this specific PR), how do you square that with the `hermetically sealed apps` part of Nix's philosophy?

I am afraid that is not achievable for modern desktop apps without some kind of sandboxing. Almost everything depends on some D-Bus or systemd service so we would need something like what Flatpak does with `xdg-dbus-proxy`.

So I would say that part of philosophy is more “marketing speak” than anything that works in today’s reality. But another important pillar of Nix is pragmatism, and viewed through that optics, it can be said to be “hermetic enough” – at least for domains other than desktop environments.
