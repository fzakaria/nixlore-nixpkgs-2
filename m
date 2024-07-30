From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution, epiphany: Webkitgtk bubblewrapper crashes when LD_LIBRARY path points into /run/current-system/** (the case on a pipewire system with jack emulation)
Date: Tue, 30 Jul 2024 07:04:02 +0000
Message-ID: <110468.c2257621602@nixpkgs.nixlore.dev>
In-Reply-To: <110468@nixpkgs.nixlore.dev>
References: <110468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110468#issuecomment-2257621602
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround from https://github.com/NixOS/nixpkgs/issues/110468#issuecomment-874989177 was applied to the NixOS module in https://github.com/NixOS/nixpkgs/pull/136475.

But we should not need it since we no longer have webkitgtk use fdo backend either.
