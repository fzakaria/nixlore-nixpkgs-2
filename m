From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agkozak-zsh-prompt: init at 3.11.1
Date: Sat, 05 Mar 2022 20:27:13 +0000
Message-ID: <162657.rc820144935@nixpkgs.nixlore.dev>
In-Reply-To: <162657.patch.0fb036a25fa7@nixpkgs.nixlore.dev>
References: <162657@nixpkgs.nixlore.dev> <162657.patch.0fb036a25fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162657#discussion_r820144935
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/agkozak-zsh-prompt/default.nix b/pkgs/shells/zsh/agkozak-zsh-prompt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    plugindir="$out/share/zsh/site-functions"
> +
> +    mkdir -p "$plugindir"
> +    cp -r -- lib/ agkozak-zsh-prompt.plugin.zsh prompt_agkozak-zsh-prompt_setup "$plugindir"/

Why is the license copied?
