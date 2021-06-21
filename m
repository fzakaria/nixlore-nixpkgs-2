From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privacyIDEA: 3.5.2 -> 3.6
Date: Mon, 21 Jun 2021 08:53:57 +0000
Message-ID: <127599.rc655194376@nixpkgs.nixlore.dev>
In-Reply-To: <127599.patch.5aad4e73b6c1@nixpkgs.nixlore.dev>
References: <127599@nixpkgs.nixlore.dev> <127599.patch.5aad4e73b6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127599#discussion_r655194376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/privacyidea/default.nix b/pkgs/development/python-modules/privacyidea/default.nix
> @@ -1,43 +1,37 @@
> [...]
> +    sha256 = "sha256-yywkQ3TdBzRMbJGY0Seaprztgt0JrCAbgqosMQ5fcQM=";
>      fetchSubmodules = true;
>    };
>  
> -  patches = [
> -    # Subset of https://github.com/privacyidea/privacyidea/commit/359db6dd10212b8a210e0a83536e92e9e796a1f8,
> -    # fixes app context errors in tests. Can be removed on the next bump.
> -    ./fix-tests.patch

Please delete this file.
