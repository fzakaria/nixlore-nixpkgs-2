From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Wed, 26 Jul 2023 16:02:26 +0000
Message-ID: <243062.r1548109026@nixpkgs.nixlore.dev>
In-Reply-To: <243062@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#pullrequestreview-1548109026
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

there's still a corner case of the live server getting a bit stuck when you rename the output file you're currently viewing, in that case it'll just show a "could not GET" message and won't reload anything. but that's almost certainly a `live-server` issue, so we'd call this good now.

Reviewed-by: pennae <pennae@users.noreply.github.com>
