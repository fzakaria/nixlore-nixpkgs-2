From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 14 May 2021 02:57:25 +0000
Message-ID: <105026.c840972023@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-840972023
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some commits worth picking up (these don't make sense outside of this PR):

* https://github.com/bobrik/nixpkgs/commit/28b6df194f5a2180d7253289e1fe1578e245b191 `gtk2` blocks 115 packages
* https://github.com/bobrik/nixpkgs/commit/9597e11d5aba02bb10578fa1a9ef90e0b2668ea9 `gsl` blocks 38 packages
* https://github.com/bobrik/nixpkgs/commit/7d48978de84b75a39498e265bb44cfc5849233b7 `python3Packages.dbus-python` blocks 37 packages


Also open PRs:

* #122941 `python2` blocks 212 packages
* #122938 `autogen` blocks 88 packages
