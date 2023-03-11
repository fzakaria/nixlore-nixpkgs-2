From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium needs new/additional maintainers
Date: Sat, 11 Mar 2023 18:44:39 +0000
Message-ID: <197609.c1464979976@nixpkgs.nixlore.dev>
In-Reply-To: <197609@nixpkgs.nixlore.dev>
References: <197609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197609#issuecomment-1464979976
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, thanks for your replies and sorry for my delayed response (the offers are a bit "vague" (understandably) so I wasn't sure what to say).

I decided to open #213862 to track the issues/task so that the process of maintaining Chromium will hopefully become a bit more transparent. Feel free to drop comments there and you can also reach me via Matrix (@primeos:matrix.org).

Are you still interested? If so, looking into https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1464976039 might be a good first task as we still have approx. two months left to figure it out (but we shouldn't wait that long - 1-2 weeks would be much better). I'd probably do the following (in that order):
1) Search on https://bugs.chromium.org/p/chromium/issues/list to see if someone else already ran into that error
2) Check which commit introduced the change that causes that error (and probably revert it to see if that does indeed fix things)
3) Check why we get the error (we might "simply" need a newer LLVM version but it could also be something else)
