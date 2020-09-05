From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gotify's HTTP framework is in debug mode
Date: Sat, 05 Sep 2020 14:06:36 +0000
Message-ID: <97210.c687616137@nixpkgs.nixlore.dev>
In-Reply-To: <97210@nixpkgs.nixlore.dev>
References: <97210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97210#issuecomment-687616137
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But we do build it in production mode, ([upstream docs](https://gotify.net/docs/build)) according to this:

https://github.com/NixOS/nixpkgs/blob/f3bf0f173ec9b302c2613dfb6d76dc49b889f321/pkgs/servers/gotify/default.nix#L52

I tried also setting `GIN_MODE=release` during build and during run and it did not help. Maybe consult upstream?
