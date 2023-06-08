From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira: init at 0.3.3
Date: Thu, 08 Jun 2023 13:33:19 +0000
Message-ID: <236648.rc1223050989@nixpkgs.nixlore.dev>
In-Reply-To: <236648.patch.584b622eae35@nixpkgs.nixlore.dev>
References: <236648@nixpkgs.nixlore.dev> <236648.patch.584b622eae35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236648#discussion_r1223050989
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/phira/default.nix b/pkgs/games/phira/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "a non-commercial community-driven rhythm game inspired by Phigros";
> +    homepage = "https://github.com/TeamFlos/phira";
> +    license = licenses.gpl3Plus;
> +    mainProgram = "phira-main";
> +    maintainers = with maintainers; [ aleksana ];
> +    platforms = platforms.unix;

`buildRustPackage` already comes with a default

```suggestion
```
