From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: meeting recordings have no sound
Date: Fri, 17 Jul 2020 23:13:51 +0000
Message-ID: <93341.c660375990@nixpkgs.nixlore.dev>
In-Reply-To: <93341@nixpkgs.nixlore.dev>
References: <93341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93341#issuecomment-660375990
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `strace` reveals that Zoom requires `libfaac1.so` on its PATH. PR incoming.
