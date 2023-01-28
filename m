From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to start xdg-desktop-portal-gnome after logging on Gnome
Date: Sat, 28 Jan 2023 15:10:56 +0000
Message-ID: <206630.c1407418352@nixpkgs.nixlore.dev>
In-Reply-To: <206630@nixpkgs.nixlore.dev>
References: <206630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206630#issuecomment-1407418352
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly the same thing happens on my system, but the offending service in my case was opensnitch-ui, which also starts too early and causes xdg-desktop-portal to fail.
