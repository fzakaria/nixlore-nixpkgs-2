From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some configuration options for gnome not working
Date: Thu, 21 Jan 2021 12:08:18 +0000
Message-ID: <110310.c764599660@nixpkgs.nixlore.dev>
In-Reply-To: <110310@nixpkgs.nixlore.dev>
References: <110310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110310#issuecomment-764599660
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Software consumes a lot of memory even if it is not launched and is quite slow also there are alternatives that are being worked on like [Souk](https://gitlab.gnome.org/haecker-felix/souk). So people in future might want to switch the gui for flatpak. If handling by exclude package doesn't look like a good solution then adding a module for flatpak to choose to install the software center would be better.
