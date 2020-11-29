From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: 0.11.91 -> 0.12.3
Date: Sun, 29 Nov 2020 08:57:25 +0000
Message-ID: <102061.r540459685@nixpkgs.nixlore.dev>
In-Reply-To: <102061@nixpkgs.nixlore.dev>
References: <102061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102061#pullrequestreview-540459685
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of `nixpkgs-review pr 102061` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package built:

- gogs

Tested OK on `linux x64`:
- Enabled via `service.gogs`
- Setup using `service.gogs.useWizard` with sqlite3 backend
- Created repo, pushed commit via http

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
