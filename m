From: "PartemImperium" <PartemImperium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape does not do anything in aarch64-darwin.
Date: Sun, 09 Jan 2022 03:36:57 +0000
Message-ID: <153444.c1008222625@nixpkgs.nixlore.dev>
In-Reply-To: <153444@nixpkgs.nixlore.dev>
References: <153444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153444#issuecomment-1008222625
X-GitHub-Login: PartemImperium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that even in x86 darwin the window that opens at first cant be quit (working as expected). I did an override to install it as x86 (on my m1 so it runs in rosetta). When opened I hit the checkmark to not open that window on app start. After that I went back to the m1 native version and it opened a blank document and the whole window is solid black. Quiting with cmd + q works now and when opened it goes to a new document again. Still with a solid black screen. 

I dont know what would cause the GUI to fail in this way but it may help identify the issue.
