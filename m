From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.25.0 -> 0.25.1
Date: Tue, 31 May 2022 03:01:40 +0000
Message-ID: <175243.c1141619528@nixpkgs.nixlore.dev>
In-Reply-To: <175243@nixpkgs.nixlore.dev>
References: <175243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175243#issuecomment-1141619528
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By patching `fontconfig.c`, I am able to get this to build with Nix in a Docker container. I am not sure if patching in this manner is the best way of making `fontconfig` visible.

I know nothing about Docker, and very little about Kitty, so I also don't know if I can easily test whether https://github.com/kovidgoyal/kitty/blob/cc4f1c0a249f56a837680ccc2c1a43d69ba9925e/kitty/desktop.c#L40-L47 and https://github.com/kovidgoyal/kitty/blob/cc4f1c0a249f56a837680ccc2c1a43d69ba9925e/kitty/desktop.c#L116-L123 also need to be patched for proper usage on Linux.
