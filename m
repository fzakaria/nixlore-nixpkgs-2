From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix unifi ExecStop= being incompatible with systemd
Date: Thu, 14 Oct 2021 10:46:58 +0000
Message-ID: <141547.c943238948@nixpkgs.nixlore.dev>
In-Reply-To: <141547@nixpkgs.nixlore.dev>
References: <141547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141547#issuecomment-943238948
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated with explicit timeout. also restarted our unifi (6.4.54) a couple more times, the exception on shutdown is very reproducible :( no idea what causes it though.
