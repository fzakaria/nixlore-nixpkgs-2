From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cage: fix segfault when called with -m last
Date: Fri, 26 May 2023 07:41:29 +0000
Message-ID: <232917.c1563948929@nixpkgs.nixlore.dev>
In-Reply-To: <232917@nixpkgs.nixlore.dev>
References: <232917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232917#issuecomment-1563948929
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless there's any opposition I'll be merging this in a few days. With a device running in kiosk merge with cage, you are more likely to want to run it with `-m last` and that's basically not possible with this change.
