From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk-io: init at 1.2.2
Date: Thu, 27 Oct 2022 19:48:25 +0000
Message-ID: <194895.rc1007305601@nixpkgs.nixlore.dev>
In-Reply-To: <194895.patch.5ab95b1b9302@nixpkgs.nixlore.dev>
References: <194895@nixpkgs.nixlore.dev> <194895.patch.5ab95b1b9302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194895#discussion_r1007305601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/trunk-io/default.nix b/pkgs/development/tools/trunk-io/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib;{
> +    homepage = "https://trunk.io/";
> +    description = "Developer experience toolkit used to check, test, merge, and monitor code";
> +    maintainers = with maintainers; [ aaronjheng ];

license is missing
