From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conceal: init at 0.3.2
Date: Fri, 07 Apr 2023 19:02:30 +0000
Message-ID: <225181.rc1160900434@nixpkgs.nixlore.dev>
In-Reply-To: <225181.patch.a360e21d11d5@nixpkgs.nixlore.dev>
References: <225181@nixpkgs.nixlore.dev> <225181.patch.a360e21d11d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225181#discussion_r1160900434
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/conceal/default.nix b/pkgs/applications/misc/conceal/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A trash collector written in Rust";
> +    homepage = "https://github.com/TD-Sky/conceal";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.jedsek ];

```suggestion
    maintainers = with maintainers; [ jedsek ];
```
