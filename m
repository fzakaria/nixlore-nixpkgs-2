From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Wed, 16 Mar 2022 09:21:41 +0000
Message-ID: <164372.rc827788836@nixpkgs.nixlore.dev>
In-Reply-To: <164372.patch.34d0b8601c75@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.patch.34d0b8601c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r827788836
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with lib; {
> +    description =
> +      "Command line interface for managing and enhancing git commit messages with co-authors";
> +    homepage = "https://github.com/hekmekk/git-team";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lockejan ];
> +    platforms = platforms.linux ++ platforms.darwin;

Default for `buildGoModule`.
```suggestion
```
