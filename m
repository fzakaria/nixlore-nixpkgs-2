From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempo: expands the module
Date: Tue, 06 Sep 2022 23:51:14 +0000
Message-ID: <189396.rc964263319@nixpkgs.nixlore.dev>
In-Reply-To: <189396.rc962332727@nixpkgs.nixlore.dev>
References: <189396@nixpkgs.nixlore.dev> <189396.rc962332727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189396#discussion_r964263319
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/tracing/tempo.nix b/nixos/modules/services/tracing/tempo.nix
> @@ -1,60 +1,546 @@
> [...]
> +    enum
> +    ints
> +    listOf
> +    nullOr
> +    path
> +    port
> +    str
> +    ;

Done
