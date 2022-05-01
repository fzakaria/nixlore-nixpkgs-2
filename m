From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Sun, 01 May 2022 17:58:19 +0000
Message-ID: <170953.c1114297187@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#issuecomment-1114297187
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you take `package-lock.json` directly from upstream? Can we turn `generate-dependencies.sh` into an update script that also downloads the newest `package-lock.json`?

Yup, that's right. `_package-lock.json` is taken [from upstream](https://raw.githubusercontent.com/photoprism/photoprism/220302-0059f429/frontend/package-lock.json). I can for sure make the script also download it.

Should I somehow make the script get the version from the .nix file, or is a `version` bash variable on the script itself enough?
