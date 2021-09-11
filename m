From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-mail: 4.12.2 -> 4.12.7
Date: Sat, 11 Sep 2021 19:26:44 +0000
Message-ID: <136403.rc706659948@nixpkgs.nixlore.dev>
In-Reply-To: <136403.patch.837957f919ed@nixpkgs.nixlore.dev>
References: <136403@nixpkgs.nixlore.dev> <136403.patch.837957f919ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136403#discussion_r706659948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/electron-mail/default.nix b/pkgs/applications/networking/mailreaders/electron-mail/default.nix
> @@ -1,13 +1,13 @@
> -{ appimageTools, lib, fetchurl }:
> +{ appimageTools, lib, fetchurl, libsecret, stdenv, glibc }:

```suggestion
{ appimageTools, lib, fetchurl, libsecret, stdenv }:
```
