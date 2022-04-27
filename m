From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 14:02:11 +0000
Message-ID: <170550.c1111042242@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111042242
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pimeys yes unfortunately there is a peer dependency mismatch with react I haven't gotten around to fixing. You can force npm to ignore the mismatch with npm install -f since the mismatch is in a frontend dep unrelated to prisma.
