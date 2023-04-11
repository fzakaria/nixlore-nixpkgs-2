From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kickoff: init at v0.7.0
Date: Tue, 11 Apr 2023 13:42:51 +0000
Message-ID: <223553.rc1162841013@nixpkgs.nixlore.dev>
In-Reply-To: <223553.patch.f674237d9fea@nixpkgs.nixlore.dev>
References: <223553@nixpkgs.nixlore.dev> <223553.patch.f674237d9fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223553#discussion_r1162841013
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kickoff/default.nix b/pkgs/applications/misc/kickoff/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Minimalistic program launcher";
> +    homepage = "https://github.com/j0ru/kickoff";
> +    license = licenses.gpl3Plus;
> +    mainProgram = "kickoff";
> +    maintainers = with maintainers; [ pyxels ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = platforms.linux;
```
