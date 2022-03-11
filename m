From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:04:30 +0000
Message-ID: <163582.rc824856594@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.cfc95ec96f34@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.cfc95ec96f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824856594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/brickd/default.nix b/pkgs/servers/brickd/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -  src = fetchgit {
> -    url = "git://github.com/Tinkerforge/brickd.git";
> -    rev = "refs/tags/v${version}";
> -    sha256 = "0m2q01sbgf8z4559jpr6k3jivb8x98vxv1fhgx8nfcjbwz1q83gb";
> +  src = fetchFromGitHub {
> +    owner = "Tinkerforge";
> +    repo = "brickd";
> +    rev = "v2.1.1";

```suggestion
    rev = "v${version}";
```
