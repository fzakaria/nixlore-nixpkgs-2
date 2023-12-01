From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next 2023-06-02/coreutils-9.3 broke all builds on nfs for me
Date: Fri, 01 Dec 2023 21:01:32 +0000
Message-ID: <244331.c1836771295@nixpkgs.nixlore.dev>
In-Reply-To: <244331@nixpkgs.nixlore.dev>
References: <244331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244331#issuecomment-1836771295
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, trying to switch to 23.11. Can't build anything on company desktops. Thanks for the investigation work.

I tried using an overlay with an older version of coreutils, but then no binary cache (and compiling everything from scratch runs into other issues I haven't investigated).

Did you manage to find a workaround? Or even which patch of the bug threads actually fixes the issue (can't stay on 9.1 forever)?
