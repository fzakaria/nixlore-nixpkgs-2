From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: enable parallel building
Date: Sat, 29 Jul 2023 12:24:35 +0000
Message-ID: <238728.c1656719037@nixpkgs.nixlore.dev>
In-Reply-To: <238728@nixpkgs.nixlore.dev>
References: <238728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238728#issuecomment-1656719037
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's indeed a good difference - on my machine the build went from 7m5 to 1m41!

Unfortunately since this change the result is no longer reproducible (#245360). Let's see if we can get the best of both worlds somehow :)
