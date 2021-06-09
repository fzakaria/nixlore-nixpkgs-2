From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: support cross-compilation by disabling docs and introspection
Date: Wed, 09 Jun 2021 17:13:49 +0000
Message-ID: <126118.c857879989@nixpkgs.nixlore.dev>
In-Reply-To: <126118@nixpkgs.nixlore.dev>
References: <126118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126118#issuecomment-857879989
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, gi-docgen indeed fails for the same reason as that other PR. I guess that's worth looking into at some point, but I think it's not _that_ big of a deal to miss some documentation when cross-compiling -- for now.
