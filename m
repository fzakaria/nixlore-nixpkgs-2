From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockroachdb-bin: init at 23.1.7
Date: Fri, 30 Jun 2023 08:59:20 +0000
Message-ID: <240683.rc1247629735@nixpkgs.nixlore.dev>
In-Reply-To: <240683.rc1247611467@nixpkgs.nixlore.dev>
References: <240683@nixpkgs.nixlore.dev> <240683.rc1247611467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240683#discussion_r1247629735
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,70 +1,52 @@
> [...]
> +  # work on nix.
> +  # You can generate the hashes with
> +  # nix-prefetch-url --type sha256 --unpack ...
> +  src = fetchTarball (lib.getAttr stdenv.system {
> +    x86_64-linux = {
> +      name = "cockroach-release-${version}";
> +      url = "https://binaries.cockroachdb.com/cockroach-v${version}.linux-amd64.tgz";
> +      sha256 = "1ra2l02psy449hay89nh87qwh3rspfcfb5i9r9gasd0qx8ybnbpc";

Now that I know of `store prefetch-file <url>`, with pleasure.
