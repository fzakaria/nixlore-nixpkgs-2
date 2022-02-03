From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.27.3 -> 6.28.2
Date: Thu, 03 Feb 2022 18:07:35 +0000
Message-ID: <157977.c1029260770@nixpkgs.nixlore.dev>
In-Reply-To: <157977@nixpkgs.nixlore.dev>
References: <157977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157977#issuecomment-1029260770
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only behavior change looks minor

> MemTableList::TrimHistory now use allocated bytes when max_write_buffer_size_to_maintain > 0(default in TrasactionDB, introduced in PR#5022) Fix #8371.
