From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: add stripExclude
Date: Mon, 01 May 2023 11:13:38 +0000
Message-ID: <218783.c1529593096@nixpkgs.nixlore.dev>
In-Reply-To: <218783@nixpkgs.nixlore.dev>
References: <218783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218783#issuecomment-1529593096
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I've been off for a little while, I've now pushed a new commit which changes the setting to `stripExclude`, rather than only supporting extensions.

It now supports both filenames (e.g. `foo.rlib`) as well as full path patterns from `$prefix` (e.g. `*.rlib` or `lib/build/*`).
