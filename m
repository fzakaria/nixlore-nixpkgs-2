From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 13:10:07 +0000
Message-ID: <232490.rc1423970085@nixpkgs.nixlore.dev>
In-Reply-To: <232490.rc1369154809@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.rc1369154809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1423970085
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netmeta/default.nix b/pkgs/tools/networking/netmeta/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "monogon-dev";
> +    repo = "NetMeta";
> +    rev = "af1f83e25e33c10fc6889c80d52b142a32d5521a";
> +    hash = "sha256-T4OxUGgTbWWIo8W/4zZFHT415zR6KfDj3/fMitU19hc=";
> +  };
> +
> +  subPackages = [
> +    "cmd/helloworld"

Removed helloworld from subpackages
