From: "voidus" <voidus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cffi: patch failing test
Date: Thu, 27 Oct 2022 15:26:49 +0000
Message-ID: <198077.c1293704569@nixpkgs.nixlore.dev>
In-Reply-To: <198077@nixpkgs.nixlore.dev>
References: <198077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198077#issuecomment-1293704569
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also unconditionally include the patch, because the test suite already detects the python version, but I like that it's obvious from the nix code what the patch is supposed to affect
