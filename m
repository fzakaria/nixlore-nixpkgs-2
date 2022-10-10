From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: init at 150_28
Date: Mon, 10 Oct 2022 20:10:31 +0000
Message-ID: <194656.rc991609060@nixpkgs.nixlore.dev>
In-Reply-To: <194656.rc991038097@nixpkgs.nixlore.dev>
References: <194656@nixpkgs.nixlore.dev> <194656.rc991038097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194656#discussion_r991609060
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
> @@ -0,0 +1,72 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "parsec-bin";
> +  version = "150_28";
> +
> +  src = fetchurl {
> +    url = "https://builds.parsecgaming.com/package/parsec-linux.deb";

That is actually still the latest version (150_28). The program downloads updates to `parsecd-$VERSION.so` on its own, so the installer download itself has been stable for some time.
