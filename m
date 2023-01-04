From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: add scim-keycloak-user-storage-spi plugin
Date: Wed, 04 Jan 2023 14:59:08 +0000
Message-ID: <207953.rc1061571183@nixpkgs.nixlore.dev>
In-Reply-To: <207953.rc1061500596@nixpkgs.nixlore.dev>
References: <207953@nixpkgs.nixlore.dev> <207953.rc1061500596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207953#discussion_r1061571183
X-GitHub-Login: SuperSandro2000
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

There is none in the repo and maven cannot download it.
