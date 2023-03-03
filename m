From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Androidenv is missing cmdline-tools
Date: Fri, 03 Mar 2023 16:03:27 +0000
Message-ID: <208047.c1453752232@nixpkgs.nixlore.dev>
In-Reply-To: <208047@nixpkgs.nixlore.dev>
References: <208047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208047#issuecomment-1453752232
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally I merged most of the code inside this branch, so it's time to close this issue. Some more work that comes to my mind:

 - Use dependencies of each package in the XML files to automatically add dependencies of a package. It needs a refactor.
 - The way we handle ndk-bundle here needs to be reviewed.

Maybe I'll spend some time in the future on them, but I don't have any plan to do so. In the end, especial thanks to @numinit, @Artturin , @SuperSandro2000.
