From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "wayland: mark as broken on darwin""
Date: Mon, 06 Feb 2023 09:45:11 +0000
Message-ID: <214895.c1418795370@nixpkgs.nixlore.dev>
In-Reply-To: <214895@nixpkgs.nixlore.dev>
References: <214895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214895#issuecomment-1418795370
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't agree if what betweens _useful_ and _all_ functionality includes the non-existence of headers in `wayland.dev` and libraries in `wayland`:

I'm not entirely sure I understand what you mean here, but the headers should be built if and only if the libraries are, since otherwise the headers would be useless. The reason to have current Wayland be buildable for macOS and other Unixes is to have the wayland-scanner binary and associated .pc file available.
