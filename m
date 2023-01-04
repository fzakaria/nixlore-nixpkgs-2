From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: add scim-keycloak-user-storage-spi plugin
Date: Wed, 04 Jan 2023 13:49:10 +0000
Message-ID: <207953.rc1061500596@nixpkgs.nixlore.dev>
In-Reply-To: <207953.patch.0874afef464c@nixpkgs.nixlore.dev>
References: <207953@nixpkgs.nixlore.dev> <207953.patch.0874afef464c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207953#discussion_r1061500596
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix b/pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/justin-stephenson/scim-keycloak-user-storage-spi";
> +    description = "A third party module that extends Keycloak, allow for user storage in an external scimv2 server";
> +    sourceProvenance = with sourceTypes; [
> +      fromSource
> +      binaryBytecode  # dependencies

Which dependencies?
