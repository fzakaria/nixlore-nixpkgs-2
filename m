From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a52dec: fix -fno-common build by removing 'inline' keyword clobber
Date: Sat, 02 Jul 2022 16:27:33 +0000
Message-ID: <179922.c1172924027@nixpkgs.nixlore.dev>
In-Reply-To: <179922@nixpkgs.nixlore.dev>
References: <179922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179922#issuecomment-1172924027
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build does not fail on isolation. Needs system-wide `-fno-common` default.
