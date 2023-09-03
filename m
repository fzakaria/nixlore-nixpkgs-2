From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS boots to tty1 instead of graphical session
Date: Sun, 03 Sep 2023 14:49:09 +0000
Message-ID: <251974.c1704325372@nixpkgs.nixlore.dev>
In-Reply-To: <251974@nixpkgs.nixlore.dev>
References: <251974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251974#issuecomment-1704325372
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if I wasn't clear. Normally SDDM automatically switches to the tty it started on, no matter what that might be. I want to know whether SDDM starts on tty2 (which it shouldn't) and the automatic switching doesn't work either, or if the switch to tty2 somehow causes SDDM to start on and switch to tty7.

Please log in on tty6 after SDDM has started, run `loginctl` and report the TTY column where USER is sddm.
