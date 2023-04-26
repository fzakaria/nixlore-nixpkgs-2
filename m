From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_24: init at 24.0.5
Date: Wed, 26 Apr 2023 13:12:50 +0000
Message-ID: <225309.rc1177860329@nixpkgs.nixlore.dev>
In-Reply-To: <225309.patch.1c353c50ff6f@nixpkgs.nixlore.dev>
References: <225309@nixpkgs.nixlore.dev> <225309.patch.1c353c50ff6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225309#discussion_r1177860329
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -274,4 +274,18 @@ rec {
> [...]
> +    cliRev = "v${version}";
> +    cliHash = "sha256-BgD277G42Y6MgFDSTH/1g8xfkU+XuZ7tnkRrHP4JBj0=";
> +    mobyRev = "v${version}";
> +    mobyHash = "sha256-BgD277G42Y6MgFDSTH/1g8xfkU+XuZ7tnkRrHP4JBj0=";
> +    runcRev = "v1.1.4";
> +    runcHash = "sha256-ougJHW1Z+qZ324P8WpZqawY1QofKnn8WezP7orzRTdA=";
> +    containerdRev = "v1.6.19";
> +    containerdHash = lib.fakeHash;

This should be `"sha256-Us7NEv2BngV1Q/Bkuv4XOjVjpqThL0LnIH+yciPG3L8="`
