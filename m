From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.11.1
Date: Mon, 25 Jul 2022 00:54:49 +0000
Message-ID: <148646.c1193440030@nixpkgs.nixlore.dev>
In-Reply-To: <148646@nixpkgs.nixlore.dev>
References: <148646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148646#issuecomment-1193440030
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to download the standard library from the Content Store to run patterns, so I bumped the version from `v1.11.1` -> `v.1.19.2`:
* https://github.com/djanatyn/nixpkgs/commit/25ca91368c8177194e710829be81f80c49f38a6b

I needed to switch to a newer version of GCC, and to add a `dbus` dependency.

After upgrading, I was able to pull down the standard library, and to evaluate patterns using `<std/mem.pat>`. However, I still had issues with the file dialog.
