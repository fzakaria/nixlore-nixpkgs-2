From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: add scim-keycloak-user-storage-spi plugin
Date: Thu, 05 Jan 2023 08:44:18 +0000
Message-ID: <207953.rc1062230862@nixpkgs.nixlore.dev>
In-Reply-To: <207953.rc1061500596@nixpkgs.nixlore.dev>
References: <207953@nixpkgs.nixlore.dev> <207953.rc1061500596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207953#discussion_r1062230862
X-GitHub-Login: s1341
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

removing.
