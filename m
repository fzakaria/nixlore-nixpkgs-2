From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] remnote: refactor code
Date: Sun, 03 Sep 2023 19:58:02 +0000
Message-ID: <251774.rc1314309438@nixpkgs.nixlore.dev>
In-Reply-To: <251774.patch.1f544402befa@nixpkgs.nixlore.dev>
References: <251774@nixpkgs.nixlore.dev> <251774.patch.1f544402befa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251774#discussion_r1314309438
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
> @@ -1,19 +1,47 @@
> [...]
> +  '';
>    meta = with lib; {
>      description = "A note-taking application focused on learning and productivity";
>      homepage = "https://remnote.com/";
>      maintainers = with maintainers; [ max-niederman jgarcia ];
>      license = licenses.unfree;
> -    platforms = platforms.linux;
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    mainProgram = "remnote";
```
