From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/pam: Allow password changing via sssd
Date: Tue, 09 May 2023 15:03:06 +0000
Message-ID: <230857.rc1188747568@nixpkgs.nixlore.dev>
In-Reply-To: <230857.rc1188735566@nixpkgs.nixlore.dev>
References: <230857@nixpkgs.nixlore.dev> <230857.rc1188735566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230857#discussion_r1188747568
X-GitHub-Login: s1341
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

woops. Sorry about that. Should I add myself too?
