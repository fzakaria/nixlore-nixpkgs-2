From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Fri, 28 Aug 2020 09:01:00 +0000
Message-ID: <96432.c682413250@nixpkgs.nixlore.dev>
In-Reply-To: <96432@nixpkgs.nixlore.dev>
References: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432#issuecomment-682413250
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, there seems to be an issue when using the zstd compression; every feature flag enabling the compression is invalid, including the following:
1. redaction_bookmarks
2. redacted_datasets
3. bookmark_written
4. log_spacemap
5. livelist
6. device_rebuild
7. zstd_compress

The zfs version registers as `zfs-2.0.0-rc1`, but the kmod seems to be stuck as `0.8.4-1`.
