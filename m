From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otc-auth: init at 2.0.3
Date: Thu, 24 Aug 2023 12:26:10 +0000
Message-ID: <251125.rc1304245786@nixpkgs.nixlore.dev>
In-Reply-To: <251125.patch.7baec19b10da@nixpkgs.nixlore.dev>
References: <251125@nixpkgs.nixlore.dev> <251125.patch.7baec19b10da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251125#discussion_r1304245786
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/otc-auth/default.nix b/pkgs/tools/admin/otc-auth/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +        --fish <($out/bin/otc-auth completion fish) \
> +        --zsh <($out/bin/otc-auth completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/iits-consulting/otc-auth";
> +    description = "Open Source CLI for the Open Telekom Cloud written in go.";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```

https://github.com/NixOS/nixpkgs/blob/ff67dad5711efe6daf0b1a0038b17093617ae502/lib/licenses.nix#L1156
