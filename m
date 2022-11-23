From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] maintainers: mobile: add members and packages
Date: Wed, 23 Nov 2022 11:56:44 +0000
Message-ID: <202325.rc1030354127@nixpkgs.nixlore.dev>
In-Reply-To: <202325.rc1030038611@nixpkgs.nixlore.dev>
References: <202325@nixpkgs.nixlore.dev> <202325.rc1030038611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202325#discussion_r1030354127
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -467,7 +467,9 @@ with lib.maintainers; {
>  
>    mobile = {
>      members = [
> +      mindavi
>        samueldr
> +      tomfitzhenry

I think there's enough cross-over between the goals/roles that the *Mobile NixOS maintainers* and *Mobile ecosystems in Nixpkgs maintainers* could be in the same team, `mobile`.

This would broaden the contributor/review pool, help those contributors be aware of other mobile changes, and help ensure efforts are aligned.

If the need arises to split these roles into two teams, we could do so then.

If, alternatively, we choose to have two separate teams, how about `mobile-hardware` (or `mobile-boot` or `mobile-platform` or `mobile-nixos`), and `mobile-pkgs` (or `mobile-userspace`)?
