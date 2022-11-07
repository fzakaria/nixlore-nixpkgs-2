From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: fixes for prefixed pkg-config
Date: Mon, 07 Nov 2022 19:49:01 +0000
Message-ID: <176952.c1306105892@nixpkgs.nixlore.dev>
In-Reply-To: <176952@nixpkgs.nixlore.dev>
References: <176952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176952#issuecomment-1306105892
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ffmpeg commit broke the cross-compilation of ffmpeg
`pkgsCross.aarch64-multiplatform.ffmpeg
`
```
ERROR: gnutls not found using pkg-config
If you think configure made a mistake, make sure you are using the latest
version from Git.  If the latest version fails, report the problem to the
ffmpeg-user@ffmpeg.org mailing list or IRC #ffmpeg on irc.libera.chat.
Include the log file "ffbuild/config.log" produced by configure as this will help
solve the problem.
```
