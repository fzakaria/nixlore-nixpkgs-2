From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listen1: init at 2.31.0
Date: Fri, 22 Dec 2023 14:58:41 +0000
Message-ID: <259496.rc1435139221@nixpkgs.nixlore.dev>
In-Reply-To: <259496.patch.07e2633a9ab7@nixpkgs.nixlore.dev>
References: <259496@nixpkgs.nixlore.dev> <259496.patch.07e2633a9ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259496#discussion_r1435139221
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/listen1/package.nix b/pkgs/by-name/li/listen1/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with lib; {
> +    description = "One for all free music in China";
> +    homepage = "http://listen1.github.io/listen1/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ running-grass ];
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "Listen1";

```suggestion
    mainProgram = "listen1";
```
