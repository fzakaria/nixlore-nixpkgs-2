From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moc: always use newest ffmpeg
Date: Wed, 19 May 2021 08:06:54 +0000
Message-ID: <123486.c843853955@nixpkgs.nixlore.dev>
In-Reply-To: <123486@nixpkgs.nixlore.dev>
References: <123486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123486#issuecomment-843853955
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Sure, but then we'd have to remove the withffmpeg4 argument completely.

The only reference in nixpkgs to withffmpeg4 is in that file, so I guess it's safe to drop it completely.
