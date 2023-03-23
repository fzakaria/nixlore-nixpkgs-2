From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Thu, 23 Mar 2023 09:46:59 +0000
Message-ID: <219815.rc1145929596@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1130712376@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1130712376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1145929596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, addict
> +, ninja
> +, which
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mmcv";
> +  version = "1.7.0";

That's 3 months ago. If we introduce a new package and it is a trivial update, we should do that right away unless there is a reason not to
