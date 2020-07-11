From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig_210: remove
Date: Sat, 11 Jul 2020 12:24:24 +0000
Message-ID: <92919.c657055731@nixpkgs.nixlore.dev>
In-Reply-To: <92919@nixpkgs.nixlore.dev>
References: <92919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92919#issuecomment-657055731
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Urgh, just took a closer look - in `fontconfig-conf` we use `$out/etc/fonts/conf.d` for the old version, and `$out/etc/fonts/${latestVersion}/conf.d` for the more recent version… Shouldn't it be the other way around?
