From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kroki-cli: init at 0.5.0
Date: Sun, 29 Oct 2023 13:10:27 +0000
Message-ID: <214658.rc1375434843@nixpkgs.nixlore.dev>
In-Reply-To: <214658.patch.559e2bc65b60@nixpkgs.nixlore.dev>
References: <214658@nixpkgs.nixlore.dev> <214658.patch.559e2bc65b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214658#discussion_r1375434843
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/kroki-cli/default.nix b/pkgs/tools/text/kroki-cli/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --zsh <($out/bin/kroki completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Kroki CLI";
> +    homepage = "https://github.com/yuzutech/kroki-cli";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ blaggacao ];

mainProgram = "kroki";
