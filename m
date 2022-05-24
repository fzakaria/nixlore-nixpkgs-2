From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Tue, 24 May 2022 11:43:35 +0000
Message-ID: <173782.c1135807419@nixpkgs.nixlore.dev>
In-Reply-To: <173782@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#issuecomment-1135807419
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I only looked briefly but I have not seen anything from `gobject-introspection` package being used. As far as I can tell, it parses the gir files using custom code: https://gitlab.gnome.org/jwestman/blueprint-compiler/-/blob/06278a64248cec92bb95a958eadfba453943c061/blueprintcompiler/gir.py
