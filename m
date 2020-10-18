From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] unbound: 1.11.0 -> 1.12.0
Date: Sun, 18 Oct 2020 09:53:02 +0000
Message-ID: <100058.r511127483@nixpkgs.nixlore.dev>
In-Reply-To: <100058@nixpkgs.nixlore.dev>
References: <100058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100058#pullrequestreview-511127483
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

"We" might want to consider
>  The DoH is enabled when Unbound is compiled with the nghttp2 library, with configure --with-libnghttp2.

but that can be done anytime later.

_I believe DoT protocol is much better, but on many clients there's no such choice._

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
