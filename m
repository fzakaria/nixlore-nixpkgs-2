From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Mon, 14 Feb 2022 20:10:47 +0000
Message-ID: <159973.r882133291@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#pullrequestreview-882133291
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Additional to the suggested change bellow you should wrap the `StateDirectory` directive in a `mkIf (cfg.dataDir == "/var/lib/vaultwarden")` condition so you aren't creating a directory for no reason.
