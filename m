From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: init at beta 1
Date: Sun, 06 Jun 2021 10:47:33 +0000
Message-ID: <125456.rc646113309@nixpkgs.nixlore.dev>
In-Reply-To: <125456.rc644692294@nixpkgs.nixlore.dev>
References: <125456@nixpkgs.nixlore.dev> <125456.rc644692294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125456#discussion_r646113309
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19636,6 +19636,7 @@ in
>      postgresql_11

All versions back to 9.6 inclusive are still supported upstream, so they cost us almost nothing to maintain. And a lot of people run production systems on older db releases as it's hard to schedule the downtime for an upgrade.
