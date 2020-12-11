From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: omit build id
Date: Fri, 11 Dec 2020 18:05:24 +0000
Message-ID: <106648.c743342994@nixpkgs.nixlore.dev>
In-Reply-To: <106648@nixpkgs.nixlore.dev>
References: <106648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106648#issuecomment-743342994
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tested whether the build ID is actually stable now? When I tried this a few weeks ago, it didn't work and the build id was still random.

You can extract the kernel using `scripts/extract-vmlinux` and then `readelf -n` to get the ID.
