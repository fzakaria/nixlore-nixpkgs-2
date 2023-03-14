From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epiphany: cant play videos
Date: Tue, 14 Mar 2023 12:34:40 +0000
Message-ID: <221102.c1468024309@nixpkgs.nixlore.dev>
In-Reply-To: <221102@nixpkgs.nixlore.dev>
References: <221102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221102#issuecomment-1468024309
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What environment variable did you set?

Epiphany should already have GStreamer set up by default:

https://github.com/NixOS/nixpkgs/blob/7943ea66b6c1c671d44066c5e17df766836e9b13/pkgs/desktops/gnome/core/epiphany/default.nix#L79-L84
