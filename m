From: "alex-tee" <alex-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please don't strip symbols for zrythm
Date: Sun, 12 Dec 2021 11:12:49 +0000
Message-ID: <150403.c991878269@nixpkgs.nixlore.dev>
In-Reply-To: <150403@nixpkgs.nixlore.dev>
References: <150403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150403#issuecomment-991878269
X-GitHub-Login: alex-tee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to pass `-Ddebug=true` to meson and then `dontStrip = true;` should take care of not stripping that info

maybe also `-Dstrip=false`, although that's the default https://mesonbuild.com/Builtin-options.html#core-options
