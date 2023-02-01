From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bump element native deps
Date: Wed, 01 Feb 2023 22:54:16 +0000
Message-ID: <214051.c1412853684@nixpkgs.nixlore.dev>
In-Reply-To: <214051@nixpkgs.nixlore.dev>
References: <214051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214051#issuecomment-1412853684
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has this been tested?

It has been tested that seshat and keytar still build, but not that they function correctly

> just that they're outdated?

This. In theory they should be in sync with what upstream element-desktop `package.json` contains.

Also now that we have fetchNpmDeps we can clean up a bit.
