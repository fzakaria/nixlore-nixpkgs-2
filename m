From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lemmy
Date: Sat, 24 Jun 2023 20:58:22 +0000
Message-ID: <101777.c1605729723@nixpkgs.nixlore.dev>
In-Reply-To: <101777@nixpkgs.nixlore.dev>
References: <101777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101777#issuecomment-1605729723
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you check if this https://github.com/NixOS/nixpkgs/pull/238625 fixes the tests ?

@mightyiam it seems the tests are failing. having a brief look it looks like the postgres default connection url is wrong. (it shouldn't be run/postgresql, but /run/postgresql). Have you tried to run those recently ?

Thanks for reporting!
