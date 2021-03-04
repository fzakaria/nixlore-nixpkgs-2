From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode requires both gtk2 and gtk3 while the binary needs only gtk3
Date: Thu, 04 Mar 2021 13:59:21 +0000
Message-ID: <115033.c790637289@nixpkgs.nixlore.dev>
In-Reply-To: <115033@nixpkgs.nixlore.dev>
References: <115033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115033#issuecomment-790637289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libsecret is the replacement for libgnome-keyring, not the other way around. It will probably be used at runtime when it needs to access keyring.

dconf is used by GTK, gconf should not be used at all.
