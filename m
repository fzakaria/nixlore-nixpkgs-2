From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:04:43 +0000
Message-ID: <163582.rc824856740@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.cfc95ec96f34@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.cfc95ec96f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824856740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/brickd/default.nix b/pkgs/servers/brickd/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -    url = "https://github.com/Tinkerforge/daemonlib.git";
> -    rev = "refs/tags/brickd-${version}";
> -    sha256 = "097kaz7d0rzg0ijvcna3y620k3m5fgxpqsac5gbhah8pd7vlj1a4";
> +  version = "2.1.1";
> +  daemonlib = fetchFromGitHub {
> +    owner = "Tinkerforge";
> +    repo = "daemonlib";
> +    rev = "brickd-2.1.1";

```suggestion
    rev = "brickd-${version}";
```
