From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.colord: enable the daemon
Date: Thu, 18 Aug 2022 20:22:35 +0000
Message-ID: <187121.c1219923054@nixpkgs.nixlore.dev>
In-Reply-To: <187121@nixpkgs.nixlore.dev>
References: <187121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187121#issuecomment-1219923054
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, `pkgsStatic.colord` is transitively broken because it depends on systemd.  Well, that's something to fix, but it's out of scope for this PR.
