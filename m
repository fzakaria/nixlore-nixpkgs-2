From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] finalfusion-utils: init at 0.11.2
Date: Mon, 27 Jul 2020 07:42:19 +0000
Message-ID: <93954.rc460703204@nixpkgs.nixlore.dev>
In-Reply-To: <93954.patch.2e97f552fdb0@nixpkgs.nixlore.dev>
References: <93954@nixpkgs.nixlore.dev> <93954.patch.2e97f552fdb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93954#discussion_r460703204
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/finalfusion-utils/default.nix b/pkgs/applications/science/machine-learning/finalfusion-utils/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      $out/bin/finalfusion completions $shell > finalfusion.$shell
> +    done
> +    installShellCompletion finalfusion.{bash,fish,zsh}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Utility for converting, quantizing, and querying word embeddings";
> +    homepage = "https://github.com/finalfusion/finafusion/";

Did you mean `https://github.com/finalfusion/finalfusion-utils`?
