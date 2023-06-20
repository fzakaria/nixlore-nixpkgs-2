From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystalline: init at 0.9.0
Date: Tue, 20 Jun 2023 15:35:55 +0000
Message-ID: <238775.rc1235452255@nixpkgs.nixlore.dev>
In-Reply-To: <238775.patch.6514705ef6c8@nixpkgs.nixlore.dev>
References: <238775@nixpkgs.nixlore.dev> <238775.patch.6514705ef6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238775#discussion_r1235452255
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    }'
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Language Server Protocol implementation for Crystal";
> +    homepage = "https://github.com/elbywan/crystalline";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ donovanglover ];

You may need to add yourself to `maintainers/maintainer-list.nix`, I got:

```
       error: undefined variable 'donovanglover'

       at /home/omega/.cache/nixpkgs-review/pr-238775/nixpkgs/pkgs/development/tools/language-servers/crystalline/default.nix:43:39:

           42|     license = licenses.mit;
           43|     maintainers = with maintainers; [ donovanglover ];
             |                                       ^
           44|   };
```
