From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: add librsvg
Date: Fri, 28 Aug 2020 18:02:03 +0000
Message-ID: <96552.c683003509@nixpkgs.nixlore.dev>
In-Reply-To: <96552@nixpkgs.nixlore.dev>
References: <96552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96552#issuecomment-683003509
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want librsvg's gdk-pixbuf module to be added to `GDK_PIXBUF_MODULE_FILE` env var. See `wrapGAppsHook` and `strictDeps = false`.
