From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nb
Date: Sat, 23 Jul 2022 08:22:48 +0000
Message-ID: <151138.c1193086065@nixpkgs.nixlore.dev>
In-Reply-To: <151138@nixpkgs.nixlore.dev>
References: <151138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151138#issuecomment-1193086065
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#110962 added this `nb` package. i'm using it now, can confirm all the basic functionality works (`nb ls`, `nb show`, `nb edit`, `nb add`, `nb browse`). it sounds like there might be some rough edges conditional on how the user provisions their PATH when adding `nb`'s optional dependencies (like your editor or terminal web-browser). i just put these under home-manager's `home.packages` and `nb` finds them fine.
