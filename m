From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antidote: init at 1.8.6
Date: Sun, 28 May 2023 07:07:56 +0000
Message-ID: <234462.rc1208386619@nixpkgs.nixlore.dev>
In-Reply-To: <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
References: <234462@nixpkgs.nixlore.dev> <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234462#discussion_r1208386619
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/antidote/default.nix b/pkgs/shells/zsh/antidote/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  installPhase = ''
> +    outdir=$out/share/antidote
> +    mkdir -p $outdir
> +    cp -r $src/* $outdir/
> +  '';
> +
> +  meta = {
> +    description = "Antidote is a Zsh plugin manager made from the ground up thinking about performance.";

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does. 

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
