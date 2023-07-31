From: "tek" <tek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woodpecker-*: 0.15.11 -> 1.0.0
Date: Mon, 31 Jul 2023 11:25:05 +0000
Message-ID: <246186.c1658183966@nixpkgs.nixlore.dev>
In-Reply-To: <246186@nixpkgs.nixlore.dev>
References: <246186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246186#issuecomment-1658183966
X-GitHub-Login: tek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using the new `local` backend with this, and it complains that it can't find `plugin-git` in the `PATH`, even if it's in `systemPackages`.
