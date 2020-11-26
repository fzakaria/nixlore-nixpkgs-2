From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix GHC bootstrap in pkgsMusl and include patch for binutils/16177
Date: Thu, 26 Nov 2020 01:45:25 +0000
Message-ID: <103183.c734025640@nixpkgs.nixlore.dev>
In-Reply-To: <103183@nixpkgs.nixlore.dev>
References: <103183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103183#issuecomment-734025640
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I've added the comments as suggested

Also, while doing this I realize that this patch will break the i686 build! I've added some small amount of complexity to only use ncurses6 on x86_64.
