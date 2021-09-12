From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-fzf-tab: Support darwin platform
Date: Sun, 12 Sep 2021 12:15:45 +0000
Message-ID: <137514.rc706828737@nixpkgs.nixlore.dev>
In-Reply-To: <137514.patch.65dfaa0e6d4b@nixpkgs.nixlore.dev>
References: <137514@nixpkgs.nixlore.dev> <137514.patch.65dfaa0e6d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137514#discussion_r706828737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fzf-tab/default.nix b/pkgs/shells/zsh/zsh-fzf-tab/default.nix
> @@ -40,6 +42,6 @@ in stdenv.mkDerivation rec {
>      description = "Replace zsh's default completion selection menu with fzf!";
>      license = licenses.mit;
>      maintainers = with maintainers; [ vonfry ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
