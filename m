From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose: init at 3.11.2
Date: Wed, 17 May 2023 20:07:02 +0000
Message-ID: <232485.rc1197000995@nixpkgs.nixlore.dev>
In-Reply-To: <232485.rc1196999166@nixpkgs.nixlore.dev>
References: <232485@nixpkgs.nixlore.dev> <232485.rc1196999166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232485#discussion_r1197000995
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goose/default.nix b/pkgs/tools/misc/goose/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  checkFlags = [ "-skip=${lib.concatStringsSep "|" [
> +    # these also require a docker daemon
> +    "TestClickUpDown"
> +    "TestClickHouseFirstThree"
> +  ]}" ];
> +
> +  vendorHash = "sha256-n5aUV+FXjfAmzToRH/v4Rq9/sUkmVaSvo32058q/3nE=";

done
