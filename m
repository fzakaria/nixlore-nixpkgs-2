From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livechart: init at 1.9.1
Date: Tue, 10 May 2022 12:52:06 +0000
Message-ID: <172332.rc869197851@nixpkgs.nixlore.dev>
In-Reply-To: <172332.patch.e23a6eba2232@nixpkgs.nixlore.dev>
References: <172332@nixpkgs.nixlore.dev> <172332.patch.e23a6eba2232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172332#discussion_r869197851
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/livechart/default.nix b/pkgs/development/libraries/livechart/default.nix
> @@ -0,0 +1,34 @@
> +{stdenv, lib, vala, meson, ninja, pkg-config, fetchFromGitHub, glib, gtk3, libgee}:

> Arguments should be listed in the order they are used, with the exception of lib, which always goes first.

See: https://nixos.org/manual/nixpkgs/unstable/#sec-syntax

```suggestion
{lib, stdenv, fetchFromGitHub, vala, meson, ninja, pkg-config, gtk3, glib, libgee}:
```
