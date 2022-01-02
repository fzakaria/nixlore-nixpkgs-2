From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sun, 02 Jan 2022 17:55:27 +0000
Message-ID: <149532.rc777237884@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.fc614c37c653@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.fc614c37c653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r777237884
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/meta-attributes.section.md b/nixos/doc/manual/development/meta-attributes.section.md
> @@ -38,3 +39,12 @@ file.
>      ```ShellSession
>      $ nix-build nixos/release.nix -A manual.x86_64-linux
>      ```
> +
> +-  `buildDocsInSandbox` determines whether the option documentation

```suggestion
-  `buildDocsInSandbox` indicates whether the option documentation
```
