From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.18.0 -> 0.19.0
Date: Tue, 25 Aug 2020 13:33:14 +0000
Message-ID: <96180.rc476451316@nixpkgs.nixlore.dev>
In-Reply-To: <96180.patch.7179b10f142a@nixpkgs.nixlore.dev>
References: <96180@nixpkgs.nixlore.dev> <96180.patch.7179b10f142a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96180#discussion_r476451316
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -1,32 +1,47 @@
> [...]
> -, ensureNewerSourcesForZipFilesHook, pythonSupport ? true, pythonPackages ? null
> +{ stdenv
> +, fetchgit
> +, lib
> +, darwin
> +, git
> +, nettle
> +# Usually we'd like this to be the same version as used by rust

```suggestion
# Use the same llvmPackages version as Rust
```
