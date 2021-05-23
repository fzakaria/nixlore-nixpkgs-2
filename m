From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eukleides: specify texlive dependencies instead of buildInputs
Date: Sun, 23 May 2021 18:13:02 +0000
Message-ID: <123242.c846603192@nixpkgs.nixlore.dev>
In-Reply-To: <123242@nixpkgs.nixlore.dev>
References: <123242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123242#issuecomment-846603192
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti as maintainer, do you know why `texLive` was a build input? As far as I can tell, the package works without it, but maybe I missed some particular use case.

I have also fixed a few other problems. I will report the `-dALLOWPSTRANSPARENCY` issue upstream.
