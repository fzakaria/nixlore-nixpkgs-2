From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 14:05:05 +0000
Message-ID: <170550.c1111045658@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111045658
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pimeys yes unfortunately there is a peer dependency mismatch with react I haven't gotten around to fixing. You can force npm to ignore the mismatch with npm install -f since the mismatch is in a frontend dep unrelated to prisma.

Ideally you should aim to reduce the scope of problem by removing parts as much as you can. Delete everything but what is not working (with Prisma). Or you could start a new simple demo, which would be ideal, so you get to test Prisma and not something else.
