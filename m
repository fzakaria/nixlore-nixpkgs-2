From: "steamwalker" <steamwalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krill: init at 0.9.4
Date: Tue, 28 Dec 2021 19:31:58 +0000
Message-ID: <152487.rc776046242@nixpkgs.nixlore.dev>
In-Reply-To: <152487.rc776029785@nixpkgs.nixlore.dev>
References: <152487@nixpkgs.nixlore.dev> <152487.rc776029785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152487#discussion_r776046242
X-GitHub-Login: steamwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/krill/default.nix b/pkgs/servers/krill/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    longDescription = ''
> +      Krill is a free, open source RPKI Certificate Authority that lets you run
> +      delegated RPKI under one or multiple Regional Internet Registries (RIRs).
> +      Through its built-in publication server, Krill can publish Route Origin
> +      Authorisations (ROAs) on your own servers or with a third party.
> +    '';
> +    homepage = "https://github.com/NLnetLabs/${pname}";
> +    changelog = "https://github.com/NLnetLabs/${pname}/blob/v${version}/Changelog.md";

I felt it would make sense be consistent between the homepage and the changelog (which contains ${version}). Is that okay?

Thanks again for helping, I'm new to the community.
