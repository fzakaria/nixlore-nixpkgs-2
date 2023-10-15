From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csh: init at 20230828
Date: Sun, 15 Oct 2023 09:16:21 +0000
Message-ID: <260470.rc1359839524@nixpkgs.nixlore.dev>
In-Reply-To: <260470.rc1359801828@nixpkgs.nixlore.dev>
References: <260470@nixpkgs.nixlore.dev> <260470.rc1359801828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260470#discussion_r1359839524
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csh/package.nix b/pkgs/by-name/cs/csh/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      maintainers = [maintainers.cafkafk];
> +      mainProgram = "csh";
> +      platforms = ["aarch64-linux" "x86_64-linux"];
> +    };
> +
> +    passthru = {
> +      shellPath = "/bin/csh";
> +    };

Is there any benefit to csh over tcsh which we build from source instead of using a binary
