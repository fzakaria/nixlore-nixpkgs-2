From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ibus: don't use xdg autostart for Gnome
Date: Wed, 08 Jun 2022 15:56:08 +0000
Message-ID: <176881.c1150101841@nixpkgs.nixlore.dev>
In-Reply-To: <176881@nixpkgs.nixlore.dev>
References: <176881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176881#issuecomment-1150101841
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the fix for the services.

I verified in VM that the systemd service is properly started and that it points to the wrapped daemon. I also checked that I can add Mozc in the Control Center.
