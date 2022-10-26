From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: fix start services
Date: Wed, 26 Oct 2022 12:54:51 +0000
Message-ID: <197893.c1291991071@nixpkgs.nixlore.dev>
In-Reply-To: <197893@nixpkgs.nixlore.dev>
References: <197893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197893#issuecomment-1291991071
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error with this variant:

`lib.optional` takes a single list element, so you need to write it like this: `lib.optional cfg.automaticMigrations "mastodon-init-db.service"`
