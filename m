From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git subcommands display uncolored output in all terminals under xfce
Date: Mon, 01 Jun 2020 19:42:12 +0000
Message-ID: <89315.c637063758@nixpkgs.nixlore.dev>
In-Reply-To: <89315@nixpkgs.nixlore.dev>
References: <89315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89315#issuecomment-637063758
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For alacritty, ideally `dircolors` would have print non empty strings. See: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=35247  I'm not sure what's the status of this though...

What's the output of `git config --get color.ui`?
