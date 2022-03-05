From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sq: init at 0.15.4
Date: Sat, 05 Mar 2022 19:50:42 +0000
Message-ID: <162835.rc820141839@nixpkgs.nixlore.dev>
In-Reply-To: <162835.patch.9f19ba380e63@nixpkgs.nixlore.dev>
References: <162835@nixpkgs.nixlore.dev> <162835.patch.9f19ba380e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162835#discussion_r820141839
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sq/default.nix b/pkgs/development/tools/sq/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --bash <($out/bin/sq completion bash) \
> +      --fish <($out/bin/sq completion fish) \
> +      --zsh <($out/bin/sq completion zsh)
> +  '';
> +
> +
> +  meta = with lib; {
> +    description = "swiss-army knife for data";

```suggestion
    description = "Swiss army knife for data";
```
[First letter should be capitalised.](https://nixos.org/manual/nixpkgs/stable/#var-meta-description) Also I have never seen it with a dash. Translators don't write it with a dash either.
