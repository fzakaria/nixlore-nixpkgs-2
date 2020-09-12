From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/initrd-network-ssh: fix with real initrd secrets implementation
Date: Sat, 12 Sep 2020 19:12:24 +0000
Message-ID: <91744.c691533206@nixpkgs.nixlore.dev>
In-Reply-To: <91744@nixpkgs.nixlore.dev>
References: <91744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91744#issuecomment-691533206
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No they don't, unless you do e.g. `"${./.}"` or am I misunderstanding you? As long as they get converted back to a string (e.g. with `toString` or in this case `baseNameOf`) no copy happens.
