From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Thu, 05 Oct 2023 05:39:25 +0000
Message-ID: <255192.c1748077269@nixpkgs.nixlore.dev>
In-Reply-To: <255192@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#issuecomment-1748077269
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgsCross.aarch64-multiplatform.sway` built, no runtime closure size diff.

`sway` does not have a very big runtime closure. I found `pipewire` (and it's users) a bit different.
