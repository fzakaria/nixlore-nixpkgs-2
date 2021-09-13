From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Mon, 13 Sep 2021 08:34:51 +0000
Message-ID: <137601.c917965843@nixpkgs.nixlore.dev>
In-Reply-To: <137601@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#issuecomment-917965843
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When would /etc/protocols be missing? I think it's more-or-less required. Also, arguably it's system configuration (like /etc/{resolv.conf,services,hosts,...}) that shouldn't be hard-coded, because otherwise you have to rebuild your entire system to add a protocol.

Also, why `netbase`? On NixOS we use the `iana-etc` package.
