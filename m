From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup-toolchain-install-master: init at 1.7.3
Date: Tue, 11 May 2021 10:02:28 +0000
Message-ID: <122558.rc630028461@nixpkgs.nixlore.dev>
In-Reply-To: <122558.rc630020428@nixpkgs.nixlore.dev>
References: <122558@nixpkgs.nixlore.dev> <122558.rc630020428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122558#discussion_r630028461
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix b/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  cargoSha256 = "sha256:n7t8Ap9hdhrjmtKjfdyozf26J7yhu57pedm19CunLF4=";
> +
> +  meta = with lib; {
> +    description = "Install a rustc master toolchain usable from rustup";
> +    homepage = "https://github.com/kennytm/${pname}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ davidtwco ];
> +    platforms = platforms.all;

Fixed!
