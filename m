From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: enable checking syntax only
Date: Fri, 13 May 2022 13:12:38 +0000
Message-ID: <172730.rc872386644@nixpkgs.nixlore.dev>
In-Reply-To: <172730.patch.e175879cb025@nixpkgs.nixlore.dev>
References: <172730@nixpkgs.nixlore.dev> <172730.patch.e175879cb025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172730#discussion_r872386644
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -1739,6 +1739,17 @@ in
>        '';

I think people should be told about the option to only check syntax before they turn off checkConfig altogether. The section above this should probably mention chehckConfigSyntaxOnly, or perhaps checkConfig should become either a bool or "syntax-only".
