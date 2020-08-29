From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sat, 29 Aug 2020 22:18:53 +0000
Message-ID: <96638.rc479695475@nixpkgs.nixlore.dev>
In-Reply-To: <96638.rc479689384@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.rc479689384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479695475
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -436,6 +436,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>    };
>  
>    # Proprietary binaries; free to redistribute without modification.
> +  databricks = {
> +    fullName = "Databricks Proprietary License";
> +    url = "https://pypi.org/project/databricks-connect";
> +

Was difficult to figure it out in the license. Have now set license to free = false to be on the safe side. At an later point I will try to figure it out.
