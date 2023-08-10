From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Thu, 10 Aug 2023 16:00:50 +0000
Message-ID: <239389.c1673504051@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1673504051
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #228045 isn't closed yet.

Yeah, sddm can't correctly shutdown Wayland sessions when it uses X11 for greeter, it's a long-standing upstream issue. The only workarounds are to use Wayland for sddm itself or to not to use sddm at all.
