From: "asonix" <asonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: Add environmentFile as an option for configuring
Date: Wed, 22 Feb 2023 16:16:04 +0000
Message-ID: <214834.c1440336515@nixpkgs.nixlore.dev>
In-Reply-To: <214834@nixpkgs.nixlore.dev>
References: <214834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214834#issuecomment-1440336515
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically for postgres connection strings such as `postgres://username:password@host:port/database`. k3s supports multiple data stores for it's state and configuring those from the extra options would leak those secrets into the nix store

edit: here's the documentation for k3s datastores https://docs.k3s.io/installation/datastore
