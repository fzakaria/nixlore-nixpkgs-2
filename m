From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: Overhaul for structured settings
Date: Wed, 04 Jan 2023 15:01:14 +0000
Message-ID: <208299.c1371038144@nixpkgs.nixlore.dev>
In-Reply-To: <208299@nixpkgs.nixlore.dev>
References: <208299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208299#issuecomment-1371038144
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pinging and thank you for working on the Dokuwiki module :) The idea to put the options `superuser`, `useacl` into `dokuwiki.settings` option is a great cleanup :)
Unfortunately the PR seems really big with a lot of changes. Maybe we could split some things up into seperate PRs?
I even would split up the single commit `nixos/dokuwiki: Overhaul for structured settings` into separate PRs for easier review and to get changes faster merged:
- Put change from `mkDerivation` to `overrideAttrs` into a separate PR
- `aclOpts` addition into a separate PR
- Changes to the examples for packaging themes and plugins into a separate PR

As I said, the changes are really cool :) Would really like to help review it
