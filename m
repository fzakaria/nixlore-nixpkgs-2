From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: pipe ninja output through cat in hooks
Date: Thu, 09 Dec 2021 10:58:43 +0000
Message-ID: <149810.c989742888@nixpkgs.nixlore.dev>
In-Reply-To: <149810@nixpkgs.nixlore.dev>
References: <149810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149810#issuecomment-989742888
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-v` would work, but it also prints the full command lines (it might make sense to set that when NIX_DEBUG is set though). another workaround we've seen was setting `TERM=dumb`, but adding to the process environment has more potential for side-effects than going through cat.
