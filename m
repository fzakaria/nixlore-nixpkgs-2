From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soju: init at 0.1.2
Date: Thu, 20 May 2021 18:36:57 +0000
Message-ID: <123815.rc636364154@nixpkgs.nixlore.dev>
In-Reply-To: <123815.rc636363825@nixpkgs.nixlore.dev>
References: <123815@nixpkgs.nixlore.dev> <123815.rc636363825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123815#discussion_r636364154
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soju/default.nix b/pkgs/applications/networking/soju/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    installManPage doc/soju.1
> +  '';
> +
> +  meta = with lib; {
> +    description = "A user-friendly IRC bouncer";
> +    homepage = "https://soju.im";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ malvo ];

```
error: undefined variable 'malvo'

       at /home/jon/.cache/nixpkgs-review/pr-123815/nixpkgs/pkgs/applications/networking/soju/default.nix:36:39:

           35|     license = licenses.agpl3Only;
           36|     maintainers = with maintainers; [ malvo ];
             |                                       ^
           37|   };
```
