From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fabs: new package
Date: Tue, 11 Apr 2023 12:41:52 +0000
Message-ID: <220370.rc1162759378@nixpkgs.nixlore.dev>
In-Reply-To: <220370.rc1162708505@nixpkgs.nixlore.dev>
References: <220370@nixpkgs.nixlore.dev> <220370.rc1162708505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220370#discussion_r1162759378
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/fabs/default.nix b/pkgs/tools/backup/fabs/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    perl
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    alembic
> +    dateutil

Thanks! How could I have detected that myself? Is the only way to check against the list of aliases manually? nixpkgs-review does not seem to disable aliases when it runs...
