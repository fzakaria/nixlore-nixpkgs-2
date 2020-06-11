From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ExtUtilsPkgConfig is broken on master
Date: Thu, 11 Jun 2020 12:25:50 +0000
Message-ID: <90084.c642610425@nixpkgs.nixlore.dev>
In-Reply-To: <90084@nixpkgs.nixlore.dev>
References: <90084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90084#issuecomment-642610425
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is expecting `test_glib-2.0.pc` in `PKG_CONFIG_PATH`, but `glib` doesn't seem to provide it, so I have no idea what should provide it...
