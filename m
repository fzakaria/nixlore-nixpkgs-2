From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: take extraPlugins packageset from package option
Date: Tue, 05 Dec 2023 20:44:39 +0000
Message-ID: <257503.rc1416256964@nixpkgs.nixlore.dev>
In-Reply-To: <257503.patch.5322e1313e3c@nixpkgs.nixlore.dev>
References: <257503@nixpkgs.nixlore.dev> <257503.patch.5322e1313e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257503#discussion_r1416256964
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -38,6 +38,9 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - Cinnamon has been updated to 6.0. Please beware that the [Wayland session](https://blog.linuxmint.com/?p=4591) is still experimental in this release.
>  
> +- `services.postgresql.extraPlugins` changed it's type from a list of packages to a function that returns the former.

```suggestion
- `services.postgresql.extraPlugins` changed its type from a list of packages to a function that returns the former.
```
