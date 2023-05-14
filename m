From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-mit: init at 5.12.146
Date: Sun, 14 May 2023 12:05:20 +0000
Message-ID: <231726.rc1193134654@nixpkgs.nixlore.dev>
In-Reply-To: <231726.patch.791dc667f29b@nixpkgs.nixlore.dev>
References: <231726@nixpkgs.nixlore.dev> <231726.patch.791dc667f29b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231726#discussion_r1193134654
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-mit/default.nix b/pkgs/applications/version-management/git-mit/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, rustPlatform
> +, openssl
> +, libgit2
> +, libssh2
> +, zlib
> +, pkg-config
> +}:
> +let

```suggestion

let
```
