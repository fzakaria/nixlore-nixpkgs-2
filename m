From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lalrpop: init at 0.20.0
Date: Tue, 28 Feb 2023 20:08:18 +0000
Message-ID: <218844.rc1120711555@nixpkgs.nixlore.dev>
In-Reply-To: <218844.patch.631b86bfd0f9@nixpkgs.nixlore.dev>
References: <218844@nixpkgs.nixlore.dev> <218844.patch.631b86bfd0f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218844#discussion_r1120711555
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lalrpop/default.nix b/pkgs/development/tools/lalrpop/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cargoCheckHook
> +  '';
> +
> +  meta = with lib; {
> +    description = "LR(1) parser generator for Rust";
> +    homepage = "https://github.com/lalrpop/lalrpop";
> +    changelog = "https://github.com/lalrpop/lalrpop/blob/${src.rev}/RELEASES.md";
> +    license = with licenses; [ asl20 mit ];

```suggestion
    license = with licenses; [ asl20 /* or */ mit ];
```
