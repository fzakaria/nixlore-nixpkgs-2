From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: disable fortify3 hardening flag
Date: Mon, 31 Jul 2023 18:17:21 +0000
Message-ID: <246134.c1658915243@nixpkgs.nixlore.dev>
In-Reply-To: <246134@nixpkgs.nixlore.dev>
References: <246134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246134#issuecomment-1658915243
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed there's an old adage that's something like "if you think you've found a compiler bug, you haven't".

I'm interested in the relevance of this line:

https://github.com/dex4er/fakechroot/blob/b42d1fb9538f680af2f31e864c555414ccba842a/src/__readlink_chk.c#L25
