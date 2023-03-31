From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: add option to disable starting graphical-session
Date: Fri, 31 Mar 2023 12:19:58 +0000
Message-ID: <218716.c1491844577@nixpkgs.nixlore.dev>
In-Reply-To: <218716@nixpkgs.nixlore.dev>
References: <218716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218716#issuecomment-1491844577
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MrFreezeex I mean that I start Sway from a tty/VT (which is the recommended / only supported approach btw: https://github.com/swaywm/sway/#running; it's also the only approach that we officially support in Nixpkgs/NixOS) and not via a login/display manager that executes that `xsession-wrapper` script (so I basically (intentionally) "bypass" the whole script anyway; I never really liked that script much tbh).
Plus I don't use any systemd user units that depend on that target (then again there might be some on my system that NixOS installs by default that I didn't notice).

Anyway, therefore this change shouldn't affect my setup at all (and I cannot (properly) review it).
