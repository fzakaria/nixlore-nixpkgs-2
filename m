From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gum: init at 0.1.0
Date: Fri, 29 Jul 2022 23:05:34 +0000
Message-ID: <183396.rc933670432@nixpkgs.nixlore.dev>
In-Reply-To: <183396.patch.81a2d9876c74@nixpkgs.nixlore.dev>
References: <183396@nixpkgs.nixlore.dev> <183396.patch.81a2d9876c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183396#discussion_r933670432
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gum/default.nix b/pkgs/applications/misc/gum/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      --bash <($out/bin/gum completion bash) \
> +      --fish <($out/bin/gum completion fish) \
> +      --zsh <($out/bin/gum completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tasty Bubble Gum for your shell";
> +    homepage = "https://github.com/charmbracelet/charm";

```suggestion
    homepage = "https://github.com/charmbracelet/gum";
```
