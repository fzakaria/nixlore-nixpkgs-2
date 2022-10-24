From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Mon, 24 Oct 2022 22:02:35 +0000
Message-ID: <197613.rc1003811442@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1003811442
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coder/default.nix b/pkgs/applications/misc/coder/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      --bash <($out/bin/coder completion bash) \
> +      --zsh <($out/bin/coder completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "Software development on any infrastructure";
> +    license = licenses.agpl3Only;
> +    homepage = "https://coder.com/";

```suggestion
    homepage = "https://coder.com/";
    changelog = "https://github.com/coder/coder/releases/tag/${src.rev}";
```
