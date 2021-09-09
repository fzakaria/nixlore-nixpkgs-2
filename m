From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Thu, 09 Sep 2021 21:39:55 +0000
Message-ID: <124378.c916456727@nixpkgs.nixlore.dev>
In-Reply-To: <124378@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#issuecomment-916456727
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I conflated maintenance support with assistance support, they're still providing security fixes.
> > So we could mark 20.1.17 as deprecated on November 12th (https://www.cockroachlabs.com/docs/releases/v20.1.17) and remove it some time later.
> 
> Or rather mark it as deprecated _now_ and remove it on November 12th.

Done.


> Ah, I thought about one more thing. Not sure about the commit message. Some people find it important to use specifically worded commit messages. Possibly it is better to have several commits, with messages:

Can do, but maybe as the very last thing (after all other comments are resolved).

@SuperSandro2000 re: all the style fixes - the package was like that before, I just left it as is, I guess I can change that.
