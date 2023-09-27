From: "hschaeidt" <hschaeidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Wed, 27 Sep 2023 07:43:34 +0000
Message-ID: <251950.c1736873880@nixpkgs.nixlore.dev>
In-Reply-To: <251950@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#issuecomment-1736873880
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thank you for the update. I really appreciate the nixos implementation of mastodon as it ships all performance related best practices out of the box.

Probably this should not be part of this change, but regarding the new search changes a rebuild of the Elasticsearch indices are necessary. We do have the use case for automatic upgrades for database migrations, would it make sense to have in the long term a similar implementation for Elasticsearch indices upgrades?

Usually it is done by running `tootctl search deploy` https://docs.joinmastodon.org/admin/tootctl/#search-deploy
