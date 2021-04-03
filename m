From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam / gtk+3 broken on master
Date: Sat, 03 Apr 2021 22:38:17 +0000
Message-ID: <118155.c812935359@nixpkgs.nixlore.dev>
In-Reply-To: <118155@nixpkgs.nixlore.dev>
References: <118155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118155#issuecomment-812935359
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens with 64bit as well. Updating tracker to 3.1.1 fix it. (also require python-tap for new tests).  I can PR in a hour or so. (at least ti builds, but full system build will take ~36hours more, so I'd like if someone will be able build/test fast before merge
