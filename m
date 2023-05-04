From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinc-auditor: init at 5.21.29
Date: Thu, 04 May 2023 21:11:56 +0000
Message-ID: <226893.rc1185522145@nixpkgs.nixlore.dev>
In-Reply-To: <226893.rc1178231353@nixpkgs.nixlore.dev>
References: <226893@nixpkgs.nixlore.dev> <226893.rc1178231353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226893#discussion_r1185522145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cinc-auditor/default.nix b/pkgs/tools/misc/cinc-auditor/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, ruby, bundlerApp, bundlerUpdateScript }:
> +
> +bundlerApp {
> +  pname = "cinc-auditor-bin";

Then we can name it like this. I first thought this is a binray suffix like it is used in arch.
