From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Giara fails to start: RuntimeError: could not create new GType: giara+giara_clamp+GiaraClamp (subclass of AdwClamp)
Date: Mon, 16 May 2022 21:55:26 +0000
Message-ID: <168842.c1128175716@nixpkgs.nixlore.dev>
In-Reply-To: <168842@nixpkgs.nixlore.dev>
References: <168842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168842#issuecomment-1128175716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the package requires an older version of libadwaita. And 1.0.1 requires https://gitlab.gnome.org/jwestman/blueprint-compiler.
