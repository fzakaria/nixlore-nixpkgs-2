From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: improve enableSystemd guard for musl builds
Date: Fri, 27 May 2022 13:01:33 +0000
Message-ID: <174930.c1139597468@nixpkgs.nixlore.dev>
In-Reply-To: <174930@nixpkgs.nixlore.dev>
References: <174930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174930#issuecomment-1139597468
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `systemd` does not support `musl` builds. We should handle that by default.

Our systemd _does_ support Musl builds, actually.  We use the patchset from OpenEmbedded to make it work on Musl.
