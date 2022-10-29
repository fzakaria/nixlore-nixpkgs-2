From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 29 Oct 2022 13:16:45 +0000
Message-ID: <191768.c1295834177@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1295834177
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate the effort and support the idea of moving to RFC42-style configuration across the board, but between dropping whole sections of previously-supported configuration without a migration strategy (e.g., `extraOptions`) and the bug with nested configuration in INI generation &mdash; especially given the `auth` configuration's reliance on nested config for any OAuth configuration &mdash; personally, I don't think this PR should have been merged as-is.
