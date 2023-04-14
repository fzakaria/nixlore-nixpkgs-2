From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dokuwiki: Finally remove extraConfig
Date: Fri, 14 Apr 2023 13:50:00 +0000
Message-ID: <226141.rc1166860817@nixpkgs.nixlore.dev>
In-Reply-To: <226141.patch.e78f08fa2125@nixpkgs.nixlore.dev>
References: <226141@nixpkgs.nixlore.dev> <226141.patch.e78f08fa2125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226141#discussion_r1166860817
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -279,9 +279,9 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
>    end of life.
> 
> -- The `dokuwiki` service now takes configuration via the `services.dokuwiki.sites.<name>.settings` attribute set, `extraConfig` is deprecated and will be removed.
> -  The `{aclUse,superUser,disableActions}` attributes have been renamed, `pluginsConfig` now also accepts an attribute set of booleans, passing plain PHP is deprecated.
> -  Same applies to `acl` which now also accepts structured settings.
> +- The `dokuwiki` service now takes configuration via the `services.dokuwiki.sites.<name>.settings` attribute set, `extraConfig` has been removed.
> +  The `{aclUse,superUser,disableActions}` attributes have been renamed accordingly, `pluginsConfig` now only accepts an attribute set of booleans, passing plain PHP is no longer possible.
> +  Same applies to `acl` which now also only accepts structured settings.

```suggestion
- The `dokuwiki` service is now configured via `services.dokuwiki.sites.<name>.settings` attribute set; `extraConfig` has been removed.
  The `{aclUse,superUser,disableActions}` attributes have been renamed accordingly. `pluginsConfig` now only accepts an attribute set of booleans.
Passing plain PHP is no longer possible.
  Same applies to `acl` which now also only accepts structured `settings`.
```
