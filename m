From: "megastep" <megastep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_makeself_failing_to_build_on_Hydra:_=E2=80=9CNot_enough_spa?= =?utf-8?q?ce_left_in_/build_(2546273408_KB)_to_decompress_./makeself-test?= =?utf-8?q?.run_(1_KB)=E2=80=9D?=
Date: Fri, 22 Jan 2021 03:11:06 +0000
Message-ID: <110149.c765090512@nixpkgs.nixlore.dev>
In-Reply-To: <110149@nixpkgs.nixlore.dev>
References: <110149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110149#issuecomment-765090512
X-GitHub-Login: megastep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really sure, but I'd check what the output of the `df` command gives you since that's what's used to determine disk space. Maybe the filesystem is reporting this erroneously.
