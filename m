From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Fri, 07 Jul 2023 21:00:20 +0000
Message-ID: <201562.rc1256471130@nixpkgs.nixlore.dev>
In-Reply-To: <201562.patch.da65d1dd20ab@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.patch.da65d1dd20ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1256471130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -100,6 +100,8 @@ The module update takes care of the new config syntax and the data itself (user
>  
>  - `programs.gnupg.agent.pinentryFlavor` is now set in `/etc/gnupg/gpg-agent.conf`, and will no longer take precedence over a `pinentry-program` set in `~/.gnupg/gpg-agent.conf`.
>  
> +- The `osquery` package and an an experimental `services.osquery` module has been re-added at version 5.5.1.

```suggestion
- The `osquery` package and an an experimental `services.osquery` module have been re-added.
```
This might no longer be true when 23.11 comes out
