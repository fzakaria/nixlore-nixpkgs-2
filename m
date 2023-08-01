From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nhost: init at 1.5.2
Date: Tue, 01 Aug 2023 11:39:10 +0000
Message-ID: <246506.rc1280501423@nixpkgs.nixlore.dev>
In-Reply-To: <246506.patch.b699b7132350@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev> <246506.patch.b699b7132350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506#discussion_r1280501423
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nhost/default.nix b/pkgs/development/web/nhost/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib
> +}:

```suggestion
{ 
  buildGoModule
, fetchFromGitHub
, lib
}:
```

This makes diffs more readable.
