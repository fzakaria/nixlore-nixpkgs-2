From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Fri, 20 Nov 2020 23:17:15 +0000
Message-ID: <104419.rc528019902@nixpkgs.nixlore.dev>
In-Reply-To: <104419.patch.f5d54c88ed26@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.patch.f5d54c88ed26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r528019902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/shellhub-agent/default.nix b/pkgs/applications/networking/shellhub-agent/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "shellhub-io";
> +    repo = "shellhub";
> +    sha256 = "0cd41ing1pcf1bdaaq00w5h7lih5j2kcaa0m41g3ikm3vd1w5qna";
> +  };
> +
> +  patches = [ ./go-mod-tidy.patch ];

It would be great if you could upstream those changes and then reference the patch from the commit hash in the PR. Like https://github.com/NixOS/nixpkgs/commit/51b455552402934e7a3abd49e843e46774078664.patch.
