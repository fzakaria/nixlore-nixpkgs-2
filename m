From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.openssh: fix build
Date: Fri, 22 Apr 2022 14:29:52 +0000
Message-ID: <169795.c1106574514@nixpkgs.nixlore.dev>
In-Reply-To: <169795@nixpkgs.nixlore.dev>
References: <169795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169795#issuecomment-1106574514
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's just curious that we need this, since it doesn't look like either Void or Alpine do…

I just looked at Alpine, they also made a patch, but it is different from mine (https://git.alpinelinux.org/aports/tree/main/openssh/gss-serv.c.patch). I just tested it, it works too. Which one should I keep?
