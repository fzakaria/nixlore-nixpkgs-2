From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] maintainers: mobile: add members and packages
Date: Wed, 23 Nov 2022 05:43:47 +0000
Message-ID: <202325.rc1030038611@nixpkgs.nixlore.dev>
In-Reply-To: <202325.patch.32b8ac4dba5e@nixpkgs.nixlore.dev>
References: <202325@nixpkgs.nixlore.dev> <202325.patch.32b8ac4dba5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202325#discussion_r1030038611
X-GitHub-Login: samueldr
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

What name could it have, such that there is a distinction between the *Mobile NixOS* maintainers, and the *Mobile ecosystems in Nixpkgs* maintainers?

TBF `mobile` hasn't been used yet, but if/when generic things are upstreamed back into Nixpkgs, they would be maintained by *Mobile NixOS* maintainers.

Any suggestions?
