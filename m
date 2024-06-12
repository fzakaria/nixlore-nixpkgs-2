From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: container dns not resolving
Date: Wed, 12 Jun 2024 21:12:00 +0000
Message-ID: <226365.c2163910020@nixpkgs.nixlore.dev>
In-Reply-To: <226365@nixpkgs.nixlore.dev>
References: <226365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226365#issuecomment-2163910020
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @sedlund! Your comment made me realize that we don’t have to explicitly open a port in the firewall anymore. The module has been doing that implicitly if dns_enabled = true since the following commit has been merged: https://github.com/NixOS/nixpkgs/commit/38b27787654a6a8d429776bc91243cc2eb4dbb4c. Works with NixOS 23.11 and 24.05.
