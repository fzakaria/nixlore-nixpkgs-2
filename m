From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: build with wayland support tools
Date: Thu, 22 Apr 2021 11:31:54 +0000
Message-ID: <117656.c824760367@nixpkgs.nixlore.dev>
In-Reply-To: <117656@nixpkgs.nixlore.dev>
References: <117656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117656#issuecomment-824760367
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> "This is the wayland equivalent of xev on X11." <- That comment? Is there a source for this? I haven't compared the two but IIRC interactive-wayland will at least only print keyboard related events.

Sure, right, but do we *really* want to make such a big deal out of what is a tiny issue?

The point is, with this flag, you get a sub command that is helpful to some. For everybody else, the price is 1MB.

Don't we have bigger things to worry about?
