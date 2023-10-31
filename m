From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Tue, 31 Oct 2023 15:14:37 +0000
Message-ID: <242359.rc1377757096@nixpkgs.nixlore.dev>
In-Reply-To: <242359.patch.24ea809b7be4@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev> <242359.patch.24ea809b7be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#discussion_r1377757096
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oneVPL-intel-gpu/default.nix b/pkgs/development/libraries/oneVPL-intel-gpu/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [ libdrm libva ];
> +
> +  meta = {
> +    description = "oneAPI Video Processing Library Intel GPU implementation";
> +    homepage = "https://github.com/oneapi-src/oneVPL-intel-gpu";
> +    changelog = "";
> +    license = [ lib.licenses.mit ];
> +    platforms = lib.platforms.linux;

According to ofBorg, it's broken on aarch64-linux.
