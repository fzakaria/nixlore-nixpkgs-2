From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meilisearch: 0.9.0 -> 0.21.1
Date: Wed, 01 Sep 2021 08:42:56 +0000
Message-ID: <136353.c910071237@nixpkgs.nixlore.dev>
In-Reply-To: <136353@nixpkgs.nixlore.dev>
References: <136353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136353#issuecomment-910071237
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a different patch that does not update the dependencies.
That patch contains a change to the cargo resolver, since one of the workspace dependency (meilisearch-http) contains a default feature (mini-dashboard) that tries to make a request at compile time.
Here are the reference for the change https://doc.rust-lang.org/cargo/reference/resolver.html#resolver-versions
https://doc.rust-lang.org/cargo/reference/features.html#resolver-version-2-command-line-flags
