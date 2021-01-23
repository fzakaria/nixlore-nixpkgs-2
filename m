From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] re2: fix for pkgsStatic
Date: Sat, 23 Jan 2021 12:53:47 +0000
Message-ID: <110581.c765985787@nixpkgs.nixlore.dev>
In-Reply-To: <110581@nixpkgs.nixlore.dev>
References: <110581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110581#issuecomment-765985787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofBorg disagrees.

Using lib.optional does 26 rebuilds which is totally fine to merge into master. Please only use rebuild avoiding hacks when it would cause stdenv rebuilds. This is not such change so we don't need to do it.
