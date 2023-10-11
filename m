From: "ImBearChild" <ImBearChild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: init at 0.1
Date: Wed, 11 Oct 2023 05:49:57 +0000
Message-ID: <260344.rc1354132199@nixpkgs.nixlore.dev>
In-Reply-To: <260344.rc1354070230@nixpkgs.nixlore.dev>
References: <260344@nixpkgs.nixlore.dev> <260344.rc1354070230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260344#discussion_r1354132199
X-GitHub-Login: ImBearChild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/incus/default.nix b/pkgs/tools/admin/incus/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  excludedPackages = ["test" "incus/internal/server/db/generate" "incus-agent" "incus-migrate" "cmd/lxd-to-incus"];
> +
> +  nativeBuildInputs = [installShellFiles pkg-config];
> +  buildInputs = [
> +    lxc
> +    acl
> +    libcap
> +    cowsql.dev # TODO

Sorry for that, I forgot to delete it.
