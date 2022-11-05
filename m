From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sh: disable flaky tests
Date: Sat, 05 Nov 2022 13:06:59 +0000
Message-ID: <199441.c1304543597@nixpkgs.nixlore.dev>
In-Reply-To: <199441@nixpkgs.nixlore.dev>
References: <199441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199441#issuecomment-1304543597
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn The package uses unittest instead of pytest, so `disabledTests` won't work.
