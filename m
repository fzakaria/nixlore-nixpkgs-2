From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Expand list of supported platforms
Date: Tue, 25 Jul 2023 07:47:50 +0000
Message-ID: <143732.c1649306626@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732#issuecomment-1649306626
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you suggest it is possible to consume the Hydra jobset list to auto-generate documentation for the purpose mentioned in the original post of that PR?

Probably, but if not then the PR to amend that should be opened against the Hydra jobsets, not `lib`.  `lib` is one of the very few interfaces that nixpkgs declares to be public and stable.
