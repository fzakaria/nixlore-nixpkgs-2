From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: provide NixOS module options for macos-builder.nix
Date: Tue, 06 Jun 2023 17:30:09 +0000
Message-ID: <224479.rc1220053410@nixpkgs.nixlore.dev>
In-Reply-To: <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
References: <224479@nixpkgs.nixlore.dev> <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224479#discussion_r1220053410
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -61,3 +61,37 @@ builders-use-substitutes = true
>  ```ShellSession
>  $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
>  ```
> +
> +## As a NixOS module
> +
> +The `darwin.builder` bootstrapper runs a NixOS module with sensible defaults for

What is a bootstrapper? I think you refer to the first sentence of the section, but this sounds like you're referring to something else.

```suggestion
The `darwin.builder` package wraps a NixOS module with sensible defaults for
```

Also modules don't run. They get evaluated, but that's not even relevant here.
