From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newsflash segfaults when clicking on any article
Date: Sun, 30 Oct 2022 10:21:57 +0000
Message-ID: <198031.c1296202329@nixpkgs.nixlore.dev>
In-Reply-To: <198031@nixpkgs.nixlore.dev>
References: <198031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198031#issuecomment-1296202329
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's actually caused by setting `WEBKIT_DISABLE_COMPOSITING_MODE=1`, a workaround I took from https://github.com/NixOS/nixpkgs/issues/32580
