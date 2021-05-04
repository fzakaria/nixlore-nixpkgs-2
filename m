From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Tue, 04 May 2021 17:15:14 +0000
Message-ID: <121714.rc625961703@nixpkgs.nixlore.dev>
In-Reply-To: <121714.patch.64f2ba269fc4@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev> <121714.patch.64f2ba269fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#discussion_r625961703
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tnat64/default.nix b/pkgs/tools/networking/tnat64/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, autoreconfHook
}:
```
Standard is one line per
