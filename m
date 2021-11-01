From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk3: restore x11 support on darwin
Date: Mon, 01 Nov 2021 14:32:16 +0000
Message-ID: <132239.c956285315@nixpkgs.nixlore.dev>
In-Reply-To: <132239@nixpkgs.nixlore.dev>
References: <132239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132239#issuecomment-956285315
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless something changed, explicitly enabling X11 will not do anything as [gitlab.gnome.org/GNOME/gtk/-/commit/9109efb19e4bc92a81ad972f938856c6d6bf01f8](https://gitlab.gnome.org/GNOME/gtk/-/commit/9109efb19e4bc92a81ad972f938856c6d6bf01f8) disables it unconditionally on Darwin.

removed the disabling

used sed so that only the first occurrence of `x11_enabled = false` will be removed
