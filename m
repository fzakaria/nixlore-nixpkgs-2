From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meilisearch: 0.9.0 -> 0.21.1
Date: Sat, 04 Sep 2021 03:03:31 +0000
Message-ID: <136353.c912896959@nixpkgs.nixlore.dev>
In-Reply-To: <136353@nixpkgs.nixlore.dev>
References: <136353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136353#issuecomment-912896959
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this fix (adding the libiconv to the global overrides, crate2nix is really hard to use on darwin.
I'm going to go ahead and merge this, however I am available to do address any criticism in follow up PRs.
Feel free to comment here if you don't think anything is satisfactory.
