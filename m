From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-googlechat: init at 2021-10-18
Date: Thu, 11 Nov 2021 12:55:40 +0000
Message-ID: <145224.rc747476204@nixpkgs.nixlore.dev>
In-Reply-To: <145224.patch.90db05935937@nixpkgs.nixlore.dev>
References: <145224@nixpkgs.nixlore.dev> <145224.patch.90db05935937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145224#discussion_r747476204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-googlechat/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-googlechat/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromGitHub, pidgin, glib, json-glib, protobuf, protobufc }:
> +
> +stdenv.mkDerivation {
> +  pname = "purple-googlechat";
> +  version = "2021-10-18";

```suggestion
  version = "unstable-2021-10-18";
```
