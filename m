From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_12: fix cross
Date: Fri, 02 Jul 2021 17:10:53 +0000
Message-ID: <128888.c873141926@nixpkgs.nixlore.dev>
In-Reply-To: <128888@nixpkgs.nixlore.dev>
References: <128888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128888#issuecomment-873141926
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about better solutions (although, is there a way to put this in via cmakeFlags?), but I'm glad this is being looked at. Linking the issue I made: https://github.com/NixOS/nixpkgs/issues/127946.

It doesn't seem right that LLVM tries to link to the incorrect ncurses, do we carry this patch here or will it be upstreamed? I can imagine that other people will run into this as well.
