From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk 17
Date: Sat, 02 Oct 2021 09:55:53 +0000
Message-ID: <137956.c932725119@nixpkgs.nixlore.dev>
In-Reply-To: <137956@nixpkgs.nixlore.dev>
References: <137956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137956#issuecomment-932725119
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the`docs` target fails only during building javadoc for JavaFX, I tried also with JavaFX 17.0.0.1, but no change. Weird. (Works with enableJavaFx = false)

Also, to build JavaFX 17 i had to set COMPILE_WEBKIT=false in gradle, if someone ever has this problem

I guess this isnt so important now and just building the `images` target is good enough, so I started the PR
