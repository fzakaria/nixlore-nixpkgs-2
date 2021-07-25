From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwuzla: init at unstable-2021-07-01
Date: Sun, 25 Jul 2021 13:53:18 +0000
Message-ID: <130663.rc676150094@nixpkgs.nixlore.dev>
In-Reply-To: <130663.rc676055562@nixpkgs.nixlore.dev>
References: <130663@nixpkgs.nixlore.dev> <130663.rc676055562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130663#discussion_r676150094
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/bitwuzla/default.nix b/pkgs/applications/science/logic/bitwuzla/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      patchShebangs ..
> +    '';
> +
> +  meta = with lib; {
> +    description = "A SMT solver for fixed-size bit-vectors, floating-point arithmetic, arrays, and uninterpreted functions";
> +    homepage = "https://bitwuzla.github.io";
> +    license = licenses.mit;
> +    platforms = with platforms; linux ++ darwin;

done
