From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codespelunker: init at 1.0.0
Date: Mon, 05 Jun 2023 11:35:08 +0000
Message-ID: <236073.rc1217942497@nixpkgs.nixlore.dev>
In-Reply-To: <236073.patch.d334c136dedb@nixpkgs.nixlore.dev>
References: <236073@nixpkgs.nixlore.dev> <236073.patch.d334c136dedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236073#discussion_r1217942497
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/codespelunker/default.nix b/pkgs/development/tools/codespelunker/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  vendorHash = null;
> +
> +  meta = with lib; {
> +    description = "Command line codespelunker or code search";
> +    homepage = "https://github.com/boyter/cs";
> +    license = with licenses; [ mit unlicense ];
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.viraptor ];

Nit

```suggestion
    maintainers = with maintainers; [ viraptor ];
```
