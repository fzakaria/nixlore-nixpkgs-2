From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/flatpak: fix launching flatpaks with `DBusActivatable=true`
Date: Thu, 23 Mar 2023 03:06:14 +0000
Message-ID: <222569.c1480539432@nixpkgs.nixlore.dev>
In-Reply-To: <222569@nixpkgs.nixlore.dev>
References: <222569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222569#issuecomment-1480539432
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, the implications of this are a lot larger than I originally thought. I'm looking into another less intrusive way of fixing the issues without changing systemd. I'll look for a solution that only requires modifying the flatpak package itself and not any other system internals.
