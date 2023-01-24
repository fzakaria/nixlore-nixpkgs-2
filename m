From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmate-sh: init at 1.0.2
Date: Tue, 24 Jan 2023 00:56:48 +0000
Message-ID: <211819.c1401221641@nixpkgs.nixlore.dev>
In-Reply-To: <211819@nixpkgs.nixlore.dev>
References: <211819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211819#issuecomment-1401221641
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As _many_ have said, build-time dependency on python2 in the sandbox is fine.

Yes, yes, that is fine, but keeping python2 around for long (one of resholve's dependency is stuck with python2 and there seems to be no way to easily migrate away from that) is not the best thing I could imagine, and we should really give patsh and other alternatives a chance.
