From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf-linux: tweak make flags to supress build warnings
Date: Sat, 26 Nov 2022 18:33:55 +0000
Message-ID: <202129.c1328094223@nixpkgs.nixlore.dev>
In-Reply-To: <202129@nixpkgs.nixlore.dev>
References: <202129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202129#issuecomment-1328094223
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, makes sense. Worth moving `"ASCIIDOC8=1"` to `makeFlags` as well just for consistency?
