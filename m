From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 15:16:30 +0000
Message-ID: <188272.rc958617566@nixpkgs.nixlore.dev>
In-Reply-To: <188272.patch.a69d2301a4bd@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.patch.a69d2301a4bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958617566
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trillian/gomod2nix.toml b/pkgs/tools/misc/trillian/gomod2nix.toml
> @@ -0,0 +1,167 @@
> +schema = 3
> +subPackages = ["cmd/trillian_log_server", "cmd/trillian_log_signer", "cmd/createtree", "cmd/deletetree", "cmd/updatetree"]
> +goPackagePath = "github.com/google/trillian"
> +
> +[mod]
> +  [mod."bitbucket.org/creachadair/shell"]
> +    version = "v0.0.7"
> +    hash = "sha256-8tCzjb26WacDChPL08BLPiAPSwspr+GYJGiSMHVPdA8="

indentation is allowed but not required with toml.
it can help with reading but non-indented is still pretty readable

is there much of a file size saving benefit removing the spaces (especially for mega big files) or not really?
