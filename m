From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.bravado-core: disable failing tests
Date: Tue, 07 Jun 2022 09:31:15 +0000
Message-ID: <174952.rc890994522@nixpkgs.nixlore.dev>
In-Reply-To: <174952.rc883728400@nixpkgs.nixlore.dev>
References: <174952@nixpkgs.nixlore.dev> <174952.rc883728400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174952#discussion_r890994522
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bravado-core/default.nix b/pkgs/development/python-modules/bravado-core/default.nix
> @@ -1,47 +1,106 @@
> [...]
>      six
> -    pytz
> -    msgpack
>      swagger-spec-validator
>  
> -    # the following 3 packages are included when jsonschema (3.2) is installed
> +    # the following packages are included when jsonschema (3.2) is installed
>      # as jsonschema[format], which reflects what happens in setup.py

Yes, we should. Probably after the update to 4.6.0.
