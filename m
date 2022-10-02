From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimUtils.buildVimPlugin: prevent building two times
Date: Sun, 02 Oct 2022 21:42:12 +0000
Message-ID: <192733.c1264739360@nixpkgs.nixlore.dev>
In-Reply-To: <192733@nixpkgs.nixlore.dev>
References: <192733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192733#issuecomment-1264739360
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I preferred #193529 since I dont think anyone is using rtp (the warning being just in case) ? I dont remember what but I remember the `overrideAttrs = f: addRtp (drv.overrideAttrs f);` causing some problems, which is why I would like to avoid putting it back.
a simple:
