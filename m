From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tg_owt: unstable-2021-09-15 -> unstable-2021-10-21
Date: Sat, 30 Oct 2021 10:02:30 +0000
Message-ID: <143358.c955184089@nixpkgs.nixlore.dev>
In-Reply-To: <143358@nixpkgs.nixlore.dev>
References: <143358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143358#issuecomment-955184089
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's probably best to just close this.

@ryantm maybe a check for the bot should be added to test if the old and new versions differ? In theory there might be some cases where this could make sense (important fixes for dependencies) but the commit message shouldn't be something like `tdesktop: 3.1.9 -> 3.1.9` anyway.
