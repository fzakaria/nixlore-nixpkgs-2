From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnishPackages.dynamic: fix build, use autoreconfHook269
Date: Fri, 26 Feb 2021 05:07:29 +0000
Message-ID: <114302.c786414243@nixpkgs.nixlore.dev>
In-Reply-To: <114302@nixpkgs.nixlore.dev>
References: <114302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114302#issuecomment-786414243
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's because only the `varnishPackages.varnish` is exposed as a top-level attr. this package never gets queried. Similar to how `python36Packages` also don't show as builds.
