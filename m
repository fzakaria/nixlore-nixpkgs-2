From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNpmDeps: allow package-json.lock symlinks
Date: Fri, 18 Nov 2022 06:15:50 +0000
Message-ID: <201731.c1319595660@nixpkgs.nixlore.dev>
In-Reply-To: <201731@nixpkgs.nixlore.dev>
References: <201731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201731#issuecomment-1319595660
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not require a file, though doesn't hurt to sanity check it.

@ofborg build prefetch-npm-deps.tests.lockfileV2
