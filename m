From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: init at 150_28
Date: Mon, 10 Oct 2022 10:08:32 +0000
Message-ID: <194656.rc991121662@nixpkgs.nixlore.dev>
In-Reply-To: <194656.rc991038097@nixpkgs.nixlore.dev>
References: <194656@nixpkgs.nixlore.dev> <194656.rc991038097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194656#discussion_r991121662
X-GitHub-Login: thiagokokada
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

Here is the latest [archive.org](https://web.archive.org/web/20220701000000*/https://builds.parsecgaming.com/package/parsec-linux.deb) link that I could found (from July 22th): https://web.archive.org/web/20220622215230id_/https://builds.parsecgaming.com/package/parsec-linux.deb
