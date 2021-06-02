From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pferd: init at 3.0.1
Date: Wed, 02 Jun 2021 10:36:58 +0000
Message-ID: <125210.rc643834593@nixpkgs.nixlore.dev>
In-Reply-To: <125210.patch.793616b5e65a@nixpkgs.nixlore.dev>
References: <125210@nixpkgs.nixlore.dev> <125210.patch.793616b5e65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125210#discussion_r643834593
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pferd/default.nix b/pkgs/tools/misc/pferd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    certifi
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Garmelon/PFERD";
> +    description = "Tool for downloading course-related files from ILIAS";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [ _0xbe7a ];

```suggestion
    maintainers = with maintainers; [ _0xbe7a ];
```
