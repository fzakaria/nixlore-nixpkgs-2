From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3: fix build on darwin
Date: Tue, 04 Oct 2022 13:31:32 +0000
Message-ID: <194312.rc986870708@nixpkgs.nixlore.dev>
In-Reply-To: <194312.patch.af50c2cb27d9@nixpkgs.nixlore.dev>
References: <194312@nixpkgs.nixlore.dev> <194312.patch.af50c2cb27d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194312#discussion_r986870708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/f3/default.nix b/pkgs/tools/filesystems/f3/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, lib, fetchFromGitHub
> -, parted, systemd ? null
> +, parted, systemd ? null, argp-standalone

```suggestion
, parted, systemd, argp-standalone
```
