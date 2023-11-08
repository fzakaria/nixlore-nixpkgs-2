From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Wed, 08 Nov 2023 09:28:52 +0000
Message-ID: <160346.rc1386268597@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.9a941c58e518@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.9a941c58e518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1386268597
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/README.md b/pkgs/servers/home-assistant/custom-lovelace-modules/README.md
> @@ -0,0 +1,13 @@
> [...]
> +
> +## Entrypoint
> +
> +Every lovelace module has an entrypoint in the form of a `.js` file. By
> +default the nixos module will try to load `${pname}.js` when a module is
> +configured.
> +
> +The entrypoint used can be overriden in `passthru` like this:

```suggestion
The entrypoint used can be overridden in `passthru` like this:
```
