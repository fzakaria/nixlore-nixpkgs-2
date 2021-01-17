From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: init at 0.10.0
Date: Sun, 17 Jan 2021 11:03:58 +0000
Message-ID: <109573.rc559158493@nixpkgs.nixlore.dev>
In-Reply-To: <109573.patch.5da03fc60d93@nixpkgs.nixlore.dev>
References: <109573@nixpkgs.nixlore.dev> <109573.patch.5da03fc60d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109573#discussion_r559158493
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana-agent/default.nix b/pkgs/servers/monitoring/grafana-agent/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, buildGoModule, fetchurl, fetchFromGitHub, systemd }:

I think `fetchurl` is unused here?
