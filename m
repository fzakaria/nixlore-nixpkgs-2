From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Mon, 23 Oct 2023 19:03:47 +0000
Message-ID: <232490.rc1369154809@nixpkgs.nixlore.dev>
In-Reply-To: <232490.patch.519dc43336de@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.patch.519dc43336de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1369154809
X-GitHub-Login: Janik-Haag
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

are you sure the helloworld package is needed? From what I can tell it only outputs a binary that repeatedly prints the current date/time and `I bims 1 container`
