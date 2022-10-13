From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add patch improving 9p performance
Date: Thu, 13 Oct 2022 17:53:18 +0000
Message-ID: <195830.c1277974009@nixpkgs.nixlore.dev>
In-Reply-To: <195830@nixpkgs.nixlore.dev>
References: <195830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195830#issuecomment-1277974009
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
./result/bin/nixos-test-driver  1660,85s user 156,92s system 115% cpu 26:14,37 total

After:
./result/bin/nixos-test-driver  201,56s user 142,66s system 262% cpu 2:11,06 total

Just a casual 13x speedup.
