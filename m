From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.ldbus: init at scm-0
Date: Tue, 16 Jun 2020 16:52:00 +0000
Message-ID: <90542.c644886277@nixpkgs.nixlore.dev>
In-Reply-To: <90542@nixpkgs.nixlore.dev>
References: <90542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90542#issuecomment-644886277
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when there is a server set, luarocks-nix shouldn't use a mirror. I don't remember if I already fixed it or not but while waiting for an update, you could fix the url manually and use http://luarocks.org/dev/ldbus-scm-0.rockspec instead of mirror:///
