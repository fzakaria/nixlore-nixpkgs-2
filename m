From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psql2csv: init at 0.12
Date: Sun, 05 Mar 2023 16:56:56 +0000
Message-ID: <216502.rc1125700016@nixpkgs.nixlore.dev>
In-Reply-To: <216502.patch.2ba999615a0a@nixpkgs.nixlore.dev>
References: <216502@nixpkgs.nixlore.dev> <216502.patch.2ba999615a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216502#discussion_r1125700016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/psql2csv/default.nix b/pkgs/tools/misc/psql2csv/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    wrapProgram $out/bin/psql2csv \
> +      --prefix PATH : ${lib.makeBinPath [ coreutils gnused postgresql ]}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to run a PostreSQL query and output the result as CSV";

```suggestion
    description = "Tool to run a PostreSQL query and output the result as CSV";
```
