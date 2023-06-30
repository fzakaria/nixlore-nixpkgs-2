From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockroachdb-bin: init at 23.1.7
Date: Fri, 30 Jun 2023 09:08:38 +0000
Message-ID: <240683.rc1247638783@nixpkgs.nixlore.dev>
In-Reply-To: <240683.rc1247608057@nixpkgs.nixlore.dev>
References: <240683@nixpkgs.nixlore.dev> <240683.rc1247608057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240683#discussion_r1247638783
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,70 +1,52 @@
> [...]
> +    x86_64-darwin = {
> +      name = "cockroach-release-${version}";
> +      url = "https://binaries.cockroachdb.com/cockroach-v${version}.darwin-10.9-amd64.tgz";
> +      sha256 = "0k8q8aszik437x7if4y3z19rwdkb0mra9w5gip00v0y673hsajpf";
> +    };
> +    aarch64-darwin = {
> +      name = "cockroach-release-${version}";
> +      url = "https://binaries.cockroachdb.com/cockroach-v${version}.darwin-11.0-arm64.tgz";

I guess that's why they associate arm64 with darwin 11.
