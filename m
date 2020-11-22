From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Sun, 22 Nov 2020 13:48:59 +0000
Message-ID: <104553.c731751383@nixpkgs.nixlore.dev>
In-Reply-To: <104553@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#issuecomment-731751383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path to the pulse server needs to be patched at least here:

https://gitlab.freedesktop.org/pipewire/pipewire/-/blob/7ca8491be3a730cba61ea0578b654a83bcdd552c/src/daemon/systemd/user/meson.build#L9
