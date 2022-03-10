From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Thu, 10 Mar 2022 03:37:09 +0000
Message-ID: <163082.rc823316592@nixpkgs.nixlore.dev>
In-Reply-To: <163082.patch.f163a047f593@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev> <163082.patch.f163a047f593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#discussion_r823316592
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/zeyple/default.nix b/pkgs/misc/zeyple/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = {
> +    description = "Utility program to automatically encrypt outgoing emails with GPG";
> +    homepage = "https://infertux.com/labs/zeyple/";
> +    maintainers = with lib.maintainers; [ ettom ];
> +    license = lib.licenses.agpl3Plus;
> +    platforms = lib.platforms.all;
> +  };

Stylistic, take it or leave it.

```suggestion
  meta = with lib; {
    description = "Utility program to automatically encrypt outgoing emails with GPG";
    homepage = "https://infertux.com/labs/zeyple/";
    maintainers = with maintainers; [ ettom ];
    license = licenses.agpl3Plus;
    platforms = platforms.all;
  };
```
