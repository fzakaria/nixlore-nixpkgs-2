From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life spidermonkey versions (78, 91, 102, 115, 128, 140)
Date: Fri, 11 Feb 2022 13:02:48 +0000
Message-ID: <157874.c1036192861@nixpkgs.nixlore.dev>
In-Reply-To: <157874@nixpkgs.nixlore.dev>
References: <157874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157874#issuecomment-1036192861
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the other packages that I've been monitoring:
- gjs: ok ~~It looks like gnome 42 will release in march, probably soon enough to get an official release of gjs w/moz-91 https://gitlab.gnome.org/GNOME/gjs/-/merge_requests/632~~
- couchdb: ok ~~has moz-91 support in mainline but has not cut a 3.x release. https://github.com/apache/couchdb/pull/3852~~

- cjs: has been made aware they will need another rebase to gjs-1.72 https://github.com/linuxmint/cjs/pull/101#issuecomment-1030381431

- libproxy: has duktape support in mainline but planned its next release to have moz-91 support. https://github.com/libproxy/libproxy/pull/161
