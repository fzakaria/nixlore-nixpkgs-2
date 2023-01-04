From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: add scim-keycloak-user-storage-spi plugin
Date: Wed, 04 Jan 2023 13:46:35 +0000
Message-ID: <207953.rc1061498293@nixpkgs.nixlore.dev>
In-Reply-To: <207953.patch.0874afef464c@nixpkgs.nixlore.dev>
References: <207953@nixpkgs.nixlore.dev> <207953.patch.0874afef464c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207953#discussion_r1061498293
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix b/pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, fetchFromGitHub
> +, maven
> +, javaPackages
> +}:
> +
> +javaPackages.mavenfod rec {
> +  pname = "scim-keycloak-user-storage-spi";
> +  version = "beta";

Versions are always a version string or `unstable-yyyy-mm-dd` (date when the source was produced).
