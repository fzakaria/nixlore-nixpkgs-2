From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Sun, 22 Nov 2020 13:52:43 +0000
Message-ID: <104553.c731751813@nixpkgs.nixlore.dev>
In-Reply-To: <104553@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#issuecomment-731751813
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also another path in

https://gitlab.freedesktop.org/pipewire/pipewire/-/blob/7ca8491be3a730cba61ea0578b654a83bcdd552c/src/daemon/meson.build#L21

but if I am not missing something, that is only used in a comment in the config file:

https://gitlab.freedesktop.org/pipewire/pipewire/-/blob/7ca8491be3a730cba61ea0578b654a83bcdd552c/src/daemon/pipewire.conf.in

and would cause a dependency cycle if corrected. We might need to watch monitor it in case it gets used somewhere else in the future.
