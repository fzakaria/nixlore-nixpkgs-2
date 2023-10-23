From: "A7R7" <A7R7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi doesn't open links from external applications (when commandLineArgs has newlines)
Date: Mon, 23 Oct 2023 18:43:23 +0000
Message-ID: <197243.c1775803207@nixpkgs.nixlore.dev>
In-Reply-To: <197243@nixpkgs.nixlore.dev>
References: <197243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197243#issuecomment-1775803207
X-GitHub-Login: A7R7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot open external link normally with commandLineArgs overriden.
However after removing commandLineArgs it works fine.
~You can instead put all flags into `~/.config/vivaldi-stable.conf`~ no that's for arch's vivaldi

update:
In fact, you can use commandLineArgs, but there shouldn't be any newlines included in the string.
