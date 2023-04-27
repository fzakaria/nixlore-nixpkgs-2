From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinc-auditor: init at 5.21.29
Date: Thu, 27 Apr 2023 02:22:25 +0000
Message-ID: <226893.rc1178560362@nixpkgs.nixlore.dev>
In-Reply-To: <226893.rc1178231353@nixpkgs.nixlore.dev>
References: <226893@nixpkgs.nixlore.dev> <226893.rc1178231353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226893#discussion_r1178560362
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cinc-auditor/default.nix b/pkgs/tools/misc/cinc-auditor/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, ruby, bundlerApp, bundlerUpdateScript }:
> +
> +bundlerApp {
> +  pname = "cinc-auditor-bin";

I think this is not what we want, their site says to use cinc-auditor-bin. https://cinc.sh/start/auditor/

This gem seems to provide the executable.
