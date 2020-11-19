From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceInputCompletionHook: init
Date: Thu, 19 Nov 2020 00:24:30 +0000
Message-ID: <104225.c730041905@nixpkgs.nixlore.dev>
In-Reply-To: <104225@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225#issuecomment-730041905
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing of note, is that the other PR affects how `XDG_DATA_DIRS` works fundamentally with stdenv. While this only adds new behavior when included. (and I'll open another PR to add this to mkShell, if we feel like going in this direction)
