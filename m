From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome extension "ddterm" does not work
Date: Wed, 02 Jun 2021 12:21:58 +0000
Message-ID: <125363.c852980956@nixpkgs.nixlore.dev>
In-Reply-To: <125363@nixpkgs.nixlore.dev>
References: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363#issuecomment-852980956
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If vte is used by the extension itself, not just by the program it executes, it will need something like https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gnome-shell-ext.
