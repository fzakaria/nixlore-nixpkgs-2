From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csh: init at 20230828
Date: Thu, 26 Oct 2023 08:06:55 +0000
Message-ID: <260470.rc1372757916@nixpkgs.nixlore.dev>
In-Reply-To: <260470.rc1359801828@nixpkgs.nixlore.dev>
References: <260470@nixpkgs.nixlore.dev> <260470.rc1359801828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260470#discussion_r1372757916
X-GitHub-Login: cafkafk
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

Perhaps so, clarification on whether or not we'd want it in nixpkgs would probably make sense before I fix it up further. What's the next step for that?
