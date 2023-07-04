From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Tue, 04 Jul 2023 05:25:09 +0000
Message-ID: <241339.rc1251497777@nixpkgs.nixlore.dev>
In-Reply-To: <241339.rc1251293027@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev> <241339.rc1251293027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#discussion_r1251497777
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = with lib; {
> +    description = "Prettier, as a daemon, for improved formatting speed";
> +    homepage = "https://github.com/fsouza/prettierd";
> +    license = licenses.isc;
> +    changelog = "https://github.com/fsouza/prettierd/blob/main/CHANGELOG.md";
> +    mainProgram = "prettierd";
> +    platforms = lib.platforms.linux;
> +    maintainers = with maintainers; [ NotAShelf n3oney ];

This PR has been done in collaboration with n3oney, we are in communication on Discord, and I added him as a maintainer within his knowledge.

I forgot that the PR that added him to the maintainers list was never merged, will update the maintainers list unless @n3oney has an objection.
