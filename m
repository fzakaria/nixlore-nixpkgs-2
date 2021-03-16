From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-cups-exporter: This shouldn't be packaged
Date: Tue, 16 Mar 2021 01:38:05 +0000
Message-ID: <116491.c799877346@nixpkgs.nixlore.dev>
In-Reply-To: <116491@nixpkgs.nixlore.dev>
References: <116491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116491#issuecomment-799877346
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments:

1. You need to remove it from `pkgs/top-level/all-packages.nix`.
2. You should add an alias to `pkgs/top-level/aliases.nix` stating why it was removed.
3. If it were me, I'd reword the commit to be `prometheus-cups-exporter: remove` or `...: drop`.
