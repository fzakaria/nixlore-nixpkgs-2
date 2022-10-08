From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxker: init at v0.1.5
Date: Sat, 08 Oct 2022 22:55:54 +0000
Message-ID: <195111.rc990705412@nixpkgs.nixlore.dev>
In-Reply-To: <195111.patch.61309fba90d7@nixpkgs.nixlore.dev>
References: <195111@nixpkgs.nixlore.dev> <195111.patch.61309fba90d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195111#discussion_r990705412
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oxker/default.nix b/pkgs/applications/misc/oxker/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchFromGitHub, rustPlatform }:

```suggestion
{ lib, fetchCrate, rustPlatform }:
```
