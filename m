From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: init at 0.58.2
Date: Sat, 24 Dec 2022 01:44:16 +0000
Message-ID: <206407.rc1056712502@nixpkgs.nixlore.dev>
In-Reply-To: <206407.patch.618b935c67a9@nixpkgs.nixlore.dev>
References: <206407@nixpkgs.nixlore.dev> <206407.patch.618b935c67a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206407#discussion_r1056712502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    meta = with lib; {
> +      description = "The FsAutoComplete project (FSAC) provides a backend service for rich editing or intellisense features for editors.";
> +      homepage = "https://github.com/fsharp/FsAutoComplete";
> +      changelog = "https://github.com/fsharp/FsAutoComplete/releases/tag/v${version}";
> +      license = licenses.asl20;
> +      platforms = platforms.linux;
> +      maintainers = with maintainers; [ gbtb ];
> +      mainProgram = pname;

```suggestion
```
that is the default
