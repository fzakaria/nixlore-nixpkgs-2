From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Mon, 25 Mar 2024 12:02:22 +0000
Message-ID: <254916.rc1537479115@nixpkgs.nixlore.dev>
In-Reply-To: <254916.patch.42f0200b3287@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev> <254916.patch.42f0200b3287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1537479115
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maa-cli/package.nix b/pkgs/by-name/ma/maa-cli/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    mkdir -p $out/share/fish/vendor_completions.d/
> +    $out/bin/maa complete zsh > $out/share/zsh/site-functions/_maa
> +    $out/bin/maa complete bash > $out/share/bash-completion/completions/maa.bash
> +    $out/bin/maa complete fish > $out/share/fish/vendor_completions.d/maa.fish
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple CLI for MAA by Rust.";

```suggestion
    description = "A simple CLI for MAA by Rust";
```
