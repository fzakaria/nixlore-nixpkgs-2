From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses-5's symlink approach to providing libtinfo.so is broken
Date: Sat, 02 Dec 2023 17:53:11 +0000
Message-ID: <89769.c1837214400@nixpkgs.nixlore.dev>
In-Reply-To: <89769@nixpkgs.nixlore.dev>
References: <89769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89769#issuecomment-1837214400
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a workaround that specifically adds ncurses5/6 to LD_LIBRARY_PATH in buildfhsenv might be a good short term fix.

I tried fixing ncurses properly and it's a big pain, not ready to PR that.
