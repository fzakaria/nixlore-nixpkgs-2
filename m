From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nhentai: init -> 0.4.16
Date: Wed, 01 Sep 2021 13:47:52 +0000
Message-ID: <136091.rc700230664@nixpkgs.nixlore.dev>
In-Reply-To: <136091.patch.2b9215487882@nixpkgs.nixlore.dev>
References: <136091@nixpkgs.nixlore.dev> <136091.patch.2b9215487882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136091#discussion_r700230664
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, python3Packages }:
> +python3Packages.buildPythonApplication rec {

```suggestion

python3Packages.buildPythonApplication rec {
```
This file could use some spacing, but otherwise LGTM.
