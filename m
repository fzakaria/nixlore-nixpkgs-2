From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Sun, 16 Jul 2023 22:13:09 +0000
Message-ID: <231940.rc1264754871@nixpkgs.nixlore.dev>
In-Reply-To: <231940.rc1264721011@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.rc1264721011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1264754871
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -191,6 +191,13 @@ list-id: configuration-variable-list
>  source: ../config-options.json
>  ```
>  
> +## Calling Nixpkgs from the Module System {#sec-invoke-nixpkgs-by-module}
> +
> +For [module system](#module-system) application authors, Nixpkgs provides a reusable module for the purpose of invoking Nixpkgs. Most users should not have to be aware of this. The documentation for its options is meant to be re-exposed in the application's documentation and is therefore not repeated here.

If useful, for later: [diagram](https://play.d2lang.com/?script=jFI7isMwEO11ineBvYCLBbO1qyUHkO1JENgzQiOFhOC7B_lDLEihTozeG72PWu8nN9gcWYOXAToZ00S4KIVtAKwKG3gKKmyA5QP7E47B9SlKDbpNObpqIH5-SznEg4ykoIfPPpRwlfBVzIl6PDoct6Tr2XGSpHCzD3KnmTiW7k8rCpe3YMdk8xbHUcxi_p8aaS7S20Y4hVvvfed2-Utbx1U17JyqNg7B2V_RPrHtJ1LzDgAA__8%3D&)
