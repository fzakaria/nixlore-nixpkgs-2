From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-make: init at 0.6.0
Date: Fri, 18 Aug 2023 22:28:20 +0000
Message-ID: <250014.rc1298902452@nixpkgs.nixlore.dev>
In-Reply-To: <250014.rc1298825124@nixpkgs.nixlore.dev>
References: <250014@nixpkgs.nixlore.dev> <250014.rc1298825124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250014#discussion_r1298902452
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/fzf-make/default.nix b/pkgs/development/tools/misc/fzf-make/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Fuzzy finder for Makefile";
> +    homepage = "https://github.com/kyu08/fzf-make";
> +    changelog = "https://github.com/kyu08/fzf-make/releases/tag/${src.rev}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ figsoda ];
> +    mainProgram = "fzf-make";

We need something like a "nixpkgs news dashboard" for these things.
