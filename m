From: "ooesili" <ooesili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord silently fails to open links in firefox
Date: Sat, 03 Apr 2021 23:42:10 +0000
Message-ID: <118432.c812941724@nixpkgs.nixlore.dev>
In-Reply-To: <118432@nixpkgs.nixlore.dev>
References: <118432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118432#issuecomment-812941724
X-GitHub-Login: ooesili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By fork, do you mean launch the subprocess? I think that's just what `xdg-open` does

Yes I do mean this. I had my `strace` goggles on and was thinking in terms of system calls (launching a process involves `fork(2)`-ing the current process and `execve(2)`-ing the program)
