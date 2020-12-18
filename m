From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unused: init at 0.2.0
Date: Fri, 18 Dec 2020 15:04:16 +0000
Message-ID: <107143.rc545894070@nixpkgs.nixlore.dev>
In-Reply-To: <107143.patch.edfb9f443919@nixpkgs.nixlore.dev>
References: <107143@nixpkgs.nixlore.dev> <107143.patch.edfb9f443919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107143#discussion_r545894070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unused/default.nix b/pkgs/development/tools/unused/default.nix
> @@ -0,0 +1,28 @@
> +{ rustPlatform, fetchFromGitHub, lib, stdenv

```suggestion
{ rustPlatform, fetchFromGitHub, stdenv
```
