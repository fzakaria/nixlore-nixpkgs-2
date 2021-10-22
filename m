From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] barman: 2.12 -> 2.15
Date: Fri, 22 Oct 2021 11:45:07 +0000
Message-ID: <142098.rc734468494@nixpkgs.nixlore.dev>
In-Reply-To: <142098.rc731252522@nixpkgs.nixlore.dev>
References: <142098@nixpkgs.nixlore.dev> <142098.rc731252522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142098#discussion_r734468494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
> @@ -1,29 +1,50 @@
> [...]
> +    sha256 = "127cqndg0405rad9jzba1mfhpqmyfa3kx16w345kd4n822w17ak9";
>    };
>  
> -  propagatedBuildInputs = [ python-dateutil argh psycopg2 boto3 argcomplete ];
> +  checkInputs = [
> +    mock
> +    pytest
> +    pytest-runner

mock is used in the tests https://github.com/EnterpriseDB/barman/search?q=mock
