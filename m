From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mani cli tool
Date: Tue, 16 Nov 2021 21:06:31 +0000
Message-ID: <146157.rc750661908@nixpkgs.nixlore.dev>
In-Reply-To: <146157.rc750640609@nixpkgs.nixlore.dev>
References: <146157@nixpkgs.nixlore.dev> <146157.rc750640609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146157#discussion_r750661908
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mani/default.nix b/pkgs/development/tools/mani/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles makeWrapper ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd dyff \
> +      --bash <($out/bin/dyff completion bash) \
> +      --fish <($out/bin/dyff completion fish) \
> +      --zsh <($out/bin/dyff completion zsh)
> +    wrapProgram $out/bin/mani \

updated.
