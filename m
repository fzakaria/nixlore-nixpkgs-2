From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] rocksdb: 6.10.2 -> 6.12.7
Date: Fri, 06 Nov 2020 23:12:54 +0000
Message-ID: <102401.c723340892@nixpkgs.nixlore.dev>
In-Reply-To: <102401@nixpkgs.nixlore.dev>
References: <102401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102401#issuecomment-723340892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is
```
Public API Change

    Reworked BackupableDBOptions::share_files_with_checksum_naming (new in 6.12) with some minor improvements and to better support those who were extracting files sizes from backup file names.
```
a backwards compatible change?
