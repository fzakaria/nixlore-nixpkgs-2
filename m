From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Sat, 13 Nov 2021 00:16:35 +0000
Message-ID: <145528.rc748651034@nixpkgs.nixlore.dev>
In-Reply-To: <145528.patch.d990057380fa@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev> <145528.patch.d990057380fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r748651034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/copier/default.nix b/pkgs/tools/misc/copier/default.nix
> @@ -0,0 +1,61 @@
> +{ lib, gnused, poetry, git, python3, fetchFromGitHub }:

```suggestion
{ lib, poetry, git, python3, fetchFromGitHub }:
```
sed is part of the stdenv.
