From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkml: bump to unreleased version for test suite fix
Date: Mon, 08 Nov 2021 14:47:39 +0000
Message-ID: <145071.rc744794920@nixpkgs.nixlore.dev>
In-Reply-To: <145071.patch.89ab524da2fd@nixpkgs.nixlore.dev>
References: <145071@nixpkgs.nixlore.dev> <145071.patch.89ab524da2fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145071#discussion_r744794920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libkml/default.nix b/pkgs/development/libraries/libkml/default.nix
> @@ -11,13 +11,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "libkml";
>      repo = pname;
> -    rev = version;
> -    sha256 = "0gl4cqfps9mzx6hzf3dc10hy5y8smpyf1s31sqm7w343hgsllv0z";
> +    rev = "916a801ed3143ab82c07ec108bad271aa441da16";
> +    sha256 = "sha256:0kgpmmc6dxnpqj90yplg3018d9cyykp6xd2cws49iv91w5k2c11v";

```suggestion
    sha256 = "0kgpmmc6dxnpqj90yplg3018d9cyykp6xd2cws49iv91w5k2c11v";
```
