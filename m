From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: upstream fix for macOS Big Sur (or newer) quartz crash
Date: Tue, 19 Jul 2022 06:37:32 +0000
Message-ID: <181815.c1188657492@nixpkgs.nixlore.dev>
In-Reply-To: <181815@nixpkgs.nixlore.dev>
References: <181815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181815#issuecomment-1188657492
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of #178551, and I can confirm it fixes the issue. Sorry for the confusion.

> Update: this pr and https://github.com/NixOS/nixpkgs/pull/178551 have a small difference in the patch.

This patch from MacPorts also includes https://gitlab.freedesktop.org/cairo/cairo/-/merge_requests/119 , which I think also fixes a memory leak.
