From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pidgin-sipe fails to build in nixpkgs-unstable
Date: Sun, 16 Oct 2022 11:55:08 +0000
Message-ID: <196257.c1279954254@nixpkgs.nixlore.dev>
In-Reply-To: <196257@nixpkgs.nixlore.dev>
References: <196257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196257#issuecomment-1279954254
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried adding dbus-glib to buildInputs, but ./configure seems to ignore it.

Checking for dbus-glib is only done if telepathy-glib is available. (It is not in nixpkgs-unstable.)

UPDATE: But it still doesn't pass the right dbus-glib include paths, so building fails.
