From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Fri, 12 May 2023 20:34:08 +0000
Message-ID: <218450.rc1192772062@nixpkgs.nixlore.dev>
In-Reply-To: <218450.rc1134498069@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.rc1134498069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1192772062
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = rec {
> +    description = "Runtime Executor (asdf rust clone)";
> +    homepage = "https://github.com/jdxcode/rtx";
> +    changelog = "${homepage}/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ konradmalik ];
> +    mainProgram = "rtx";

mainProgram removed, platforms added
