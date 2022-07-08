From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Fri, 08 Jul 2022 17:10:24 +0000
Message-ID: <180299.rc917002099@nixpkgs.nixlore.dev>
In-Reply-To: <180299.rc916510696@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.rc916510696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r917002099
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    longDescription = ''
> +      All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ DAlperin jk ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

Good idea, thank you
