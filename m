From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading timescaledb plugin causes issues with ensureDatabases/ensureUsers
Date: Wed, 15 Apr 2026 22:51:22 +0000
Message-ID: <214367.c4256194439@nixpkgs.nixlore.dev>
In-Reply-To: <214367@nixpkgs.nixlore.dev>
References: <214367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214367#issuecomment-4256194439
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thoughts on running this command automatically on postgresql-setup.service if the extension is installed? It seems like this needs to get run whenever a new version is installed. I'm curious what the possible downsides are.

@kirillrdy 

https://www.tigerdata.com/docs/deploy/self-hosted/upgrades/minor-upgrade
