From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Sun, 06 Jun 2021 18:10:45 +0000
Message-ID: <125234.c855438937@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-855438937
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it probably wouldn't be that hard to patch -- the a.out versions don't _do_ anything except print a message saying they're unsupported.  It's really just a policy question to ask upstream, I think -- do they want to change the defaults?  We'd probably also want to ask the maintainers of the binutils tree in NetBSD what they think, so they're not surprised by any change.
