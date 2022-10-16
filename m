From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pidgin-sipe fails to build in nixpkgs-unstable
Date: Sun, 16 Oct 2022 11:49:20 +0000
Message-ID: <196257.c1279953452@nixpkgs.nixlore.dev>
In-Reply-To: <196257@nixpkgs.nixlore.dev>
References: <196257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196257#issuecomment-1279953452
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* I tried bisecting, but hit some staging/mass-rebuilds so I aborted.
* I tried adding `dbus-glib` to buildInputs, but ./configure seems to ignore it.
