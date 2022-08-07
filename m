From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.05] zlib: add patch for CVE-2022-37434
Date: Sun, 07 Aug 2022 21:10:58 +0000
Message-ID: <185578.c1207486119@nixpkgs.nixlore.dev>
In-Reply-To: <185578@nixpkgs.nixlore.dev>
References: <185578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185578#issuecomment-1207486119
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed again.

Found the failing test:
> `test 0224...core dumped`

[This test](https://github.com/curl/curl/blob/3fe24ea322d432c47891cf27b50de1f063f5a2a1/tests/data/test224) deals with compressed data... so it would make sense that zlib would be causing this.
