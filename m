From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.14.7 -> 0.15.0
Date: Sat, 30 Apr 2022 09:00:36 +0000
Message-ID: <171001.c1113953030@nixpkgs.nixlore.dev>
In-Reply-To: <171001@nixpkgs.nixlore.dev>
References: <171001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171001#issuecomment-1113953030
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked on the PureScript Discord whether people would want PureScript-0.15.0 to be the main top-level `purescript` attribute in NixOS-22.05:

https://discord.com/channels/864614189094928394/873274004704747600/969816968603512842

> I've been somewhat maintaining purescript in Nixpkgs for a while, and I'm wondering how to handle this new release.  There is actually a NixOS release in a few weeks, and whatever we do now will basically end up in NixOS-22.05.
> 
> A couple possibilities:
> 
> 1. Just bump the top-level `purescript` attribute in Nixpkgs to 0.15.0.
> 2. Bump `purescript` in Nixpkgs to 0.15.0, but add a `purescript_0_14` top-level attribute for people who want to be on NixOS-22.05 but  continue to use purescript-0.14.
> 3. Leave `purescript` in Nixpkgs at 0.14, but add a `purescript_0_15` attribute for people who want to use the latest version.  At some point the top-level `purescript` would become `purescript_0_15` and we could optionally add a `purescript_0_14` attribute.
> 
> How are Nix users getting `purs`?  Would one of these options work better or worse for you?  (It is also possible that everyone is just getting `purs` from `easy-purescript-nix`, so it doesn't really matter what is in Nixpkgs)
