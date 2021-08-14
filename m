From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hostess 0.5.2
Date: Sat, 14 Aug 2021 09:23:28 +0000
Message-ID: <132894.rc688906506@nixpkgs.nixlore.dev>
In-Reply-To: <132894.rc684245161@nixpkgs.nixlore.dev>
References: <132894@nixpkgs.nixlore.dev> <132894.rc684245161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132894#discussion_r688906506
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hostess/default.nix b/pkgs/development/tools/hostess/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  subPackages = ["."];
> +
> +  vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +
> +  meta = with lib; {
> +    description = "An idempotent command-line utility for managing your /etc/hosts* file.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ "edlimerkaj" ];

You should push your changes to branch `hostess-0.5.2` (and not other branches), otherwise the changes won't be applied to this pull request. Also please drop this two commits from this pull request: https://github.com/identinet/nixpkgs/commit/6bfbda717d0d20d35f7f148c8c088e9087991b3e https://github.com/identinet/nixpkgs/commit/1f21571cec32fe752ee5c32cca0193504d241e59, you can drop some commits / squash some commits / update the commit message for some commits by using `git rebase` (https://docs.github.com/en/get-started/using-git/about-git-rebase), then push your changes with `--force` option.
