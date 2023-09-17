From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix javascript evaluation
Date: Sun, 17 Sep 2023 01:16:29 +0000
Message-ID: <246830.c1722359904@nixpkgs.nixlore.dev>
In-Reply-To: <246830@nixpkgs.nixlore.dev>
References: <246830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246830#issuecomment-1722359904
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I can confirm that dialog5 doesn't work with the uber-JAR but does work with the individual JARs from the pkg.tar.zst, same as the js.eval stuff. I have a new derivation ready to go but it's blocked on #255208.
