From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to upgrade caused by `gnome.vte`
Date: Wed, 19 Jan 2022 21:16:03 +0000
Message-ID: <155549.c1016875466@nixpkgs.nixlore.dev>
In-Reply-To: <155549@nixpkgs.nixlore.dev>
References: <155549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155549#issuecomment-1016875466
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue. The trace is almost identical. It seems xfce4-terminal might play a role on it. It does, however, use `vte` and not `gnome.vte`
[trace.md](https://github.com/NixOS/nixpkgs/files/7900629/trace.md)
