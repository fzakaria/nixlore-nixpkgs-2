From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: fix build of nano variant on non-ARM architectures
Date: Fri, 30 Jun 2023 19:00:03 +0000
Message-ID: <239561.c1615081281@nixpkgs.nixlore.dev>
In-Reply-To: <239561@nixpkgs.nixlore.dev>
References: <239561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239561#issuecomment-1615081281
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, the `exit 1` is not necessary, as nixpkgs uses `set -e`, but the error message is appreciated!
