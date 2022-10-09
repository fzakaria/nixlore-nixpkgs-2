From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Sun, 09 Oct 2022 21:59:35 +0000
Message-ID: <194942.rc990845901@nixpkgs.nixlore.dev>
In-Reply-To: <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev> <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#discussion_r990845901
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      mainProgram = "balena";
> +      description = "The official balena Command Line Interface";
> +      longDescription = ''
> +        The balena CLI is a Command Line Interface for balenaCloud or openBalena. It is a software
> +        tool available for Windows, macOS and Linux, used through a command prompt / terminal window.
> +        It can be used interactively or invoked in scripts. The balena CLI builds on the balena API
> +        and the balena SDK, and can also be directly imported in Node.js applications. The balena CLI
> +        is an open-source project on GitHub, and your contribution is also welcome!

```suggestion
        and the balena SDK, and can also be directly imported in Node.js applications.
```
