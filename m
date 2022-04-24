From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhandy: 1.6.1 -> 1.6.2
Date: Sun, 24 Apr 2022 08:07:45 +0000
Message-ID: <169908.c1107786907@nixpkgs.nixlore.dev>
In-Reply-To: <169908@nixpkgs.nixlore.dev>
References: <169908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169908#issuecomment-1107786907
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes and upstream diff look reasonable.

https://gitlab.gnome.org/GNOME/libhandy/-/blob/1.6.2/glade/meson.build#L44
https://github.com/GNOME/libhandy/search?q=xmllint
Looks like `xmllint` is required by the `enableGlade` build?
