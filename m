From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: init at 1.1.1
Date: Thu, 01 Jun 2023 08:52:46 +0000
Message-ID: <217233.rc1212818823@nixpkgs.nixlore.dev>
In-Reply-To: <217233.rc1212251510@nixpkgs.nixlore.dev>
References: <217233@nixpkgs.nixlore.dev> <217233.rc1212251510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217233#discussion_r1212818823
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/volta/default.nix b/pkgs/development/tools/volta/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      switch between Nodes. You can install npm package binaries in your
> +      toolchain without having to periodically reinstall them or figure out why
> +      they’ve stopped working.
> +    '';
> +    homepage = "https://volta.sh/";
> +    changelog = "https://github.com/volta-cli/volta/blob/main/RELEASES.md";
> +    license = with licenses; [bsd2];
> +    maintainers = with maintainers; [fbrs];

I like that it's so opinionated but I'll make sure to not use it in `nixpkgs` then
