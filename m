From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-gtk-theme: init at unstable-2022-01-04
Date: Fri, 07 Jan 2022 13:55:17 +0000
Message-ID: <153497.rc780277087@nixpkgs.nixlore.dev>
In-Reply-To: <153497.patch.6b9d877c85a0@nixpkgs.nixlore.dev>
References: <153497@nixpkgs.nixlore.dev> <153497.patch.6b9d877c85a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153497#discussion_r780277087
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/graphite/default.nix b/pkgs/data/themes/graphite/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  propagatedUserEnvPkgs = [
> +    gtk-engine-murrine
> +  ];
> +
> +  # These fixup steps are slow and unnecessary.
> +  dontPatchELF = true;
> +  dontRewriteSymlinks = true;

Are those really that slow? I also think setting `dontPatchElf` is the reason for the manual need of `patchShebangs` no :thinking: ?
