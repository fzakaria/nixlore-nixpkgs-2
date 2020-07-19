From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pango-view don't work
Date: Sun, 19 Jul 2020 23:50:15 +0000
Message-ID: <93491.c660729274@nixpkgs.nixlore.dev>
In-Reply-To: <93491@nixpkgs.nixlore.dev>
References: <93491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93491#issuecomment-660729274
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pango-view` is for viewing texts, not font files. The file it expects is a text file so when you pass it a binary file it will not do anything.

You can use it for installed fonts like: `pango-view --font 'Fira Code Bold' --text 'Quick brown fox jumped over the lazy dog.'`. Or you can use some other tool like `font-manager` or `gnome-font-viewer`.
