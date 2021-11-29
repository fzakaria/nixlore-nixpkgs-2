From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add webdav-server-rs
Date: Mon, 29 Nov 2021 19:44:23 +0000
Message-ID: <146965.rc758682185@nixpkgs.nixlore.dev>
In-Reply-To: <146965.patch.34ec1a380a68@nixpkgs.nixlore.dev>
References: <146965@nixpkgs.nixlore.dev> <146965.patch.34ec1a380a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146965#discussion_r758682185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/webdav-server-rs/default.nix b/pkgs/servers/webdav-server-rs/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, rpcsvc-proto
> +, enablePAM ? stdenv.isLinux
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "webdav-server-rs";
> +  # The v0.4.0 tag cannot build.  So we use the 547602e commit.
> +  version = "0.4.0-547602e";

```suggestion
  version = "unstable-2021-08-16";
```
