From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gabutdm: init at 2.1.5
Date: Mon, 08 May 2023 19:55:20 +0000
Message-ID: <230759.rc1187835211@nixpkgs.nixlore.dev>
In-Reply-To: <230759.patch.d9385a3df161@nixpkgs.nixlore.dev>
References: <230759@nixpkgs.nixlore.dev> <230759.patch.d9385a3df161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230759#discussion_r1187835211
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gabutdm/default.nix b/pkgs/applications/networking/gabutdm/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      --replace gtk-update-icon-cache gtk4-update-icon-cache
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple and faster download manager";
> +    homepage = "https://github.com/gabutakut/gabutdm";
> +    license = licenses.lgpl2;
> +    maintainers = with maintainers; [ aleksana ];

```suggestion
    maintainers = with maintainers; [ aleksana ];
    platforms = platforms.unix;
```
