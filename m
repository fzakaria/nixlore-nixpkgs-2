From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 2.9.1 -> 2.9.2
Date: Tue, 24 Jan 2023 19:26:15 +0000
Message-ID: <212467.rc1085815909@nixpkgs.nixlore.dev>
In-Reply-To: <212467.patch.8e7698746a71@nixpkgs.nixlore.dev>
References: <212467@nixpkgs.nixlore.dev> <212467.patch.8e7698746a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212467#discussion_r1085815909
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -8,7 +8,7 @@

On the line above this, can you correct the comment to use `settings` instead of `extraConfig`?
