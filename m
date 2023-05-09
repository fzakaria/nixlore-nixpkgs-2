From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/pam: Allow password changing via sssd
Date: Tue, 09 May 2023 14:54:44 +0000
Message-ID: <230857.rc1188735566@nixpkgs.nixlore.dev>
In-Reply-To: <230857.patch.d5fd4332082b@nixpkgs.nixlore.dev>
References: <230857@nixpkgs.nixlore.dev> <230857.patch.d5fd4332082b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230857#discussion_r1188735566
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sssd-ldap.nix b/nixos/tests/sssd-ldap.nix
> @@ -6,96 +6,165 @@ let
> [...]
> +  import ./make-test-python.nix ({pkgs, ...}: {
> +    name = "sssd-ldap";
>  
> -  meta = with pkgs.lib.maintainers; {
> -    maintainers = [ bbigras ];
> -  };
> +    meta = with pkgs.lib.maintainers; {
> +      maintainers = [bbigras];

don't break formatting
