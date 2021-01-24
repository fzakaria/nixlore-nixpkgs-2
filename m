From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-fzf-tab: init at 2021-01-24
Date: Sun, 24 Jan 2021 13:20:49 +0000
Message-ID: <110694.rc563291857@nixpkgs.nixlore.dev>
In-Reply-To: <110694.rc563291394@nixpkgs.nixlore.dev>
References: <110694@nixpkgs.nixlore.dev> <110694.rc563291394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110694#discussion_r563291857
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fzf-tab/default.nix b/pkgs/shells/zsh/zsh-fzf-tab/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/Aloxaf/fzf-tab";
> +    description = "Replace zsh's default completion selection menu with fzf!";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ vonfry ];
> +    platforms = platforms.linux;

It needs a more argument(`DL_EXT=bundle`) when configuring on darwin, but I cannot test it.
