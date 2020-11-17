From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: 1.20.3.3483 -> 1.20.5.3600
Date: Tue, 17 Nov 2020 20:58:37 +0000
Message-ID: <103917.rc525520217@nixpkgs.nixlore.dev>
In-Reply-To: <103917.patch.253650f6d0d3@nixpkgs.nixlore.dev>
References: <103917@nixpkgs.nixlore.dev> <103917.patch.253650f6d0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103917#discussion_r525520217
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/plex/raw.nix b/pkgs/servers/plex/raw.nix
> @@ -8,13 +8,13 @@
>  # server, and the FHS userenv and corresponding NixOS module should
>  # automatically pick up the changes.
>  stdenv.mkDerivation rec {
> -  version = "1.20.3.3483-211702a9f";
> +  version = "1.20.4.3517-ab5e1197c";

```suggestion
  version = "1.20.5.3600-47c0d9038";
```
