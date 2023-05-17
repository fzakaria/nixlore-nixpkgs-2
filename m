From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix evaluation of i686-linux
Date: Wed, 17 May 2023 11:28:02 +0000
Message-ID: <232259.c1551220181@nixpkgs.nixlore.dev>
In-Reply-To: <232259@nixpkgs.nixlore.dev>
References: <232259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232259#issuecomment-1551220181
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @Mic92 after this fix, `openjdk19_headless` has `gtk` and `X` libraries in its build closure.
The runtime dependencies might be ok, but the original PR relates to the build closure.
That could be fixed async, but please have a look. Build closure hygiene prevents unnecessary rebuilds.
