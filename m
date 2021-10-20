From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Wed, 20 Oct 2021 11:59:17 +0000
Message-ID: <141866.c947594769@nixpkgs.nixlore.dev>
In-Reply-To: <141866@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#issuecomment-947594769
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are those packages all linux only?

`xkbcommon` is limited by unix, `pywlroots` and `pywayland` are linux-only. This is already configured transitively since the python packages depend on the native libraries.
