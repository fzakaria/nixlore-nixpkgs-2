From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mame: 0.239 -> 0.242, add update script
Date: Sat, 09 Apr 2022 19:27:42 +0000
Message-ID: <167978.c1094111555@nixpkgs.nixlore.dev>
In-Reply-To: <167978@nixpkgs.nixlore.dev>
References: <167978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167978#issuecomment-1094111555
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it to use lua 5.3 because this is what is used upstream (https://github.com/mamedev/mame/blob/master/3rdparty/lua/README), and also because it fixed an error during runtime.
