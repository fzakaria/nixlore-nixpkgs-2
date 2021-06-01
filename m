From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdl: init at unstable-2021-05-06
Date: Tue, 01 Jun 2021 10:16:43 +0000
Message-ID: <125188.rc642972252@nixpkgs.nixlore.dev>
In-Reply-To: <125188.patch.3e7a90626e5f@nixpkgs.nixlore.dev>
References: <125188@nixpkgs.nixlore.dev> <125188.patch.3e7a90626e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125188#discussion_r642972252
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qdl/default.nix b/pkgs/tools/misc/qdl/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitHub, libxml2, systemd}:
> +
> +stdenv.mkDerivation {
> +  pname   = "qdl";
> +  version = "20210506";

```suggestion
  version = "unstable-2021-05-06";
```
