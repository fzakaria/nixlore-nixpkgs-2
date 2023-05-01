From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logo-ls: init at 1.3.7
Date: Mon, 01 May 2023 17:43:27 +0000
Message-ID: <229230.rc1181751058@nixpkgs.nixlore.dev>
In-Reply-To: <229230.patch.4fe2ddf284c8@nixpkgs.nixlore.dev>
References: <229230@nixpkgs.nixlore.dev> <229230.patch.4fe2ddf284c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229230#discussion_r1181751058
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/logo-ls/default.nix b/pkgs/tools/misc/logo-ls/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Modern ls command with vscode like File Icon and Git Integrations";
> +    homepage = "https://github.com/Yash-Handa/logo-ls";
> +    changelog = "https://github.com/Yash-Handa/logo-ls/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ natsukium ];
> +    platforms = platforms.unix;

```suggestion
```
