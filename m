From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ivy: init at version 0.1.13
Date: Tue, 18 Jan 2022 21:41:22 +0000
Message-ID: <155524.rc787173330@nixpkgs.nixlore.dev>
In-Reply-To: <155524.patch.e0f89ab345ce@nixpkgs.nixlore.dev>
References: <155524@nixpkgs.nixlore.dev> <155524.patch.e0f89ab345ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155524#discussion_r787173330
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ivy/default.nix b/pkgs/development/interpreters/ivy/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub, go_1_17 }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:
```
