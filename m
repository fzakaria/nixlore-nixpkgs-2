From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grcov: init at 0.8.7
Date: Sat, 19 Feb 2022 11:28:26 +0000
Message-ID: <160834.rc810480341@nixpkgs.nixlore.dev>
In-Reply-To: <160834.patch.e79a64629878@nixpkgs.nixlore.dev>
References: <160834@nixpkgs.nixlore.dev> <160834.patch.e79a64629878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160834#discussion_r810480341
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/grcov/default.nix b/pkgs/development/tools/misc/grcov/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-CdsTAMiEK8udRoD9PQSC0jQbPkdynFL0Tdw5aAZUmsM=";
> +
> +  # tests do not find grcov path correctly
> +  checkFlags = let
> +    skipList = [
> +    "test_coveralls_service_job_id_is_not_sufficient"

Indent.
Example:

```suggestion
      "test_coveralls_service_job_id_is_not_sufficient"
```
