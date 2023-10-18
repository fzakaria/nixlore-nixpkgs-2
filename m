From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Wed, 18 Oct 2023 08:11:06 +0000
Message-ID: <259224.c1767916197@nixpkgs.nixlore.dev>
In-Reply-To: <259224@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#issuecomment-1767916197
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I took the liberty of making a few changes - I suggest having a look at what has been done differently here and compare this to your version.
> 
> Feel free to adapt it to your own liking. I have added some additional comments - some of which you may want to remove.

Many thanks for your detailed changes! That was really good of you to go through it so thoroughly. I've kept your file mostly as is, removed one or two comments. Main change is I added an `-r` flag to `rm -r $out/bin` since `$out/bin` contains a `__pycache__` directory which errors and doesn't delete without the `-r` flag. Many thanks again. Much appreciated!
