From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pkgs/tools/misc: switch to fetchFromGitHub
Date: Sun, 19 Sep 2021 17:16:51 +0000
Message-ID: <138550.c922507088@nixpkgs.nixlore.dev>
In-Reply-To: <138550@nixpkgs.nixlore.dev>
References: <138550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138550#issuecomment-922507088
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hint: You can use `repo = pname;` in most cases where these values are equal. (for `tio` you can even use `owner = pname;` too)

Why?  It adds a layer of indirection without any maintainability gain, since those values being the same is coincidental at best.
