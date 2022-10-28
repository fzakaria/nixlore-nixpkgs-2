From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhs: init at 0.1.1
Date: Fri, 28 Oct 2022 14:42:59 +0000
Message-ID: <198112.c1295086887@nixpkgs.nixlore.dev>
In-Reply-To: <198112@nixpkgs.nixlore.dev>
References: <198112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198112#issuecomment-1295086887
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Thanks!

> I think it would be good for UX if we wrap the binary with these programs in its PATH,

I agree we should definitely package the dependencies with this one.

> Looks like it succeeded on your machine

It actually didn't succeed on my machine, I wasn't able to successfully build it. I was also getting some errors about not having the correct Go version, so I tried using `{ buildGoModule = buildGo118Module }` but that didn't work either.
