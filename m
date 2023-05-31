From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Wed, 31 May 2023 20:00:12 +0000
Message-ID: <218450.rc1212249073@nixpkgs.nixlore.dev>
In-Reply-To: <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1212249073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      ./completions/rtx.{bash,fish} \
> +      --zsh ./completions/_rtx
> +  '';
> +
> +  meta = rec {
> +    homepage = "https://github.com/${owner}/${pname}";
> +    description = "Polyglot runtime manager (asdf rust clone)";
> +    changelog = "${homepage}/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/jdxcode/rtx/releases/tag/v${version}";
```
lets be safe that a change in homepage is not going to break this
