From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moc: always use newest ffmpeg
Date: Wed, 19 May 2021 07:12:41 +0000
Message-ID: <123486.c843812682@nixpkgs.nixlore.dev>
In-Reply-To: <123486@nixpkgs.nixlore.dev>
References: <123486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123486#issuecomment-843812682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of pinning it to `ffmpeg_4`, shouldn't we take this opportunity and make it `ffmpeg` so we (possibly) don't have to touch it again?

Sure, but then we'd have to remove the `withffmpeg4` argument completely.
