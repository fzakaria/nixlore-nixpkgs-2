From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup.sh: verify that `find` is from findutils
Date: Wed, 15 Jun 2022 20:18:04 +0000
Message-ID: <177693.c1156890668@nixpkgs.nixlore.dev>
In-Reply-To: <177693@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693#issuecomment-1156890668
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be really nice if build inputs looked at `meta.priority`

Hrm, is that possible?

I thought that changing a package's `meta` would not affect its `drv`-hash (or the `drv`-hashes of packages which depend on it).

If `builder`s could see their inputs' `meta.priority` then changes to `meta.priority` would affect the build process, and therefore would have to affect the `drv`-hash.
