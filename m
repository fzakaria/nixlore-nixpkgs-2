From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-qldb-shell: init at 2.0.0
Date: Mon, 24 Jan 2022 23:01:23 +0000
Message-ID: <149726.rc791220813@nixpkgs.nixlore.dev>
In-Reply-To: <149726.rc791101015@nixpkgs.nixlore.dev>
References: <149726@nixpkgs.nixlore.dev> <149726.rc791101015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149726#discussion_r791220813
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/amazon-qldb-shell/default.nix b/pkgs/development/tools/amazon-qldb-shell/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    $out/bin/qldb --help
> +    $out/bin/qldb --version | grep 'qldb ${version}'
> +  '';

Wasn’t aware of this one, will have a look and update as needed.
