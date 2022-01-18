From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-21.11] e2fsprogs: 1.46.4 -> 1.46.5
Date: Tue, 18 Jan 2022 18:34:05 +0000
Message-ID: <155507.c1015698757@nixpkgs.nixlore.dev>
In-Reply-To: <155507@nixpkgs.nixlore.dev>
References: <155507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155507#issuecomment-1015698757
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Avoid a potential infinite loop in resize2fs -P when the file system is corrupted (introduced in e2fsprogs 1.45.5). (Addresses github issue https://github.com/tytso/e2fsprogs/issues/94)

justifies the backport
