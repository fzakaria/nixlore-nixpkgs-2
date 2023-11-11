From: "Miepee" <Miepee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Sat, 11 Nov 2023 12:00:51 +0000
Message-ID: <253203.rc1390214279@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1390214279
X-GitHub-Login: Miepee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2r-launcher/default.nix b/pkgs/games/am2r-launcher/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +    runScript = writeShellScript "am2r-run" ''
> +      exec -- "$1" "$@"
> +    '';
> +  };
> +in
> +buildDotnetModule {
> +  pname = "am2r-launcher";

can this get changed to `am2rlauncher` please?
