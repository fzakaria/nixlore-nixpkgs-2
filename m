From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Sun, 05 Dec 2021 22:00:58 +0000
Message-ID: <148779.c986308034@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-986308034
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Presumably, buildtime-only (and some of the runtime) Python2 uses should be fine with PyPy2 instead, which is maintained upstream and is likely to stay so?

Isn't it easier to keep Python 2 as-is? I don't think many upstreams tests their build systems with PyPy, so this will probably cause at least some issues.
