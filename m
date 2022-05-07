From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: Fix missing icons
Date: Sat, 07 May 2022 09:55:33 +0000
Message-ID: <171730.c1120178570@nixpkgs.nixlore.dev>
In-Reply-To: <171730@nixpkgs.nixlore.dev>
References: <171730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171730#issuecomment-1120178570
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the wrapper sounds like a better solution, we should probably move the g-c-c there too. Not sure why I went with the module – maybe I though GDM uses gnome-shell only as a library, essentially running the greeter in-process. But it is actually the other way around, IIRC.
