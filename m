From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] relpipe: init at 0.17.1
Date: Sun, 05 Dec 2021 05:35:27 +0000
Message-ID: <89787.rc762513333@nixpkgs.nixlore.dev>
In-Reply-To: <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev> <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787#discussion_r762513333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
> @@ -0,0 +1,195 @@
> [...]
> +        if [[ -f $src/bash-completion.sh ]]; then
> +          installShellCompletion --bash --name ${pname}.completion.bash $src/bash-completion.sh
> +        fi
> +      '';
> +
> +      meta = with lib; {
> +        maintainers = [ maintainers.MostAwesomeDude ];
> +        homepage = https://relational-pipes.globalcode.info/;

```suggestion
        homepage = "https://relational-pipes.globalcode.info/";
```
