From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/mullvad-vpn:_add_cross-platform_availabil?= =?utf-8?q?ity_announcement_to_re=E2=80=A6?=
Date: Fri, 14 Oct 2022 18:27:32 +0000
Message-ID: <195594.rc996029351@nixpkgs.nixlore.dev>
In-Reply-To: <195594.rc992835884@nixpkgs.nixlore.dev>
References: <195594@nixpkgs.nixlore.dev> <195594.rc992835884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195594#discussion_r996029351
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -265,6 +265,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
> 
>  - The Wordpress module got support for installing language packs through `services.wordpress.sites.<site>.languages`.
> 
> +- The `mullvad-vpn` module is now available cross-platform, instead of being limited to only x86_64.

Oops, good call out. I lost some context here since it's been a while since I made the change, but yes that's what we need to warn people about.

I think your suggestion works fine and fits with the rest of the release notes as well. I've updated to use that text.
