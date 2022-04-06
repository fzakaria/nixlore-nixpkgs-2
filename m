From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_*: don't force gcc8 on aarch64-linux
Date: Wed, 06 Apr 2022 12:14:12 +0000
Message-ID: <167517.c1090198438@nixpkgs.nixlore.dev>
In-Reply-To: <167517@nixpkgs.nixlore.dev>
References: <167517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167517#issuecomment-1090198438
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.18 builds but the others have test failures. The go 2  derivation is really outdated and needs several other fixes applied anyway that I've been meaning to get to, 1.16 is EOL and 1.17 will be EOL in 5 months. If you don't want to bother with fixing tests we can just drop it for 1.18 and leave the others as they are.
