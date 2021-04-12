From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gibo: 1.0.6 -> 2.2.4
Date: Mon, 12 Apr 2021 15:26:03 +0000
Message-ID: <118380.rc611729942@nixpkgs.nixlore.dev>
In-Reply-To: <118380.patch.10d036c9362c@nixpkgs.nixlore.dev>
References: <118380@nixpkgs.nixlore.dev> <118380.patch.10d036c9362c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118380#discussion_r611729942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gibo/default.nix b/pkgs/tools/misc/gibo/default.nix
> @@ -2,21 +2,21 @@
> [...]
>  
>    phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
>  
>    installPhase = ''
>      mkdir -p $out/bin $out/share/bash-completion/completions
>      cp gibo $out/bin
> -    cp gibo-completion.bash $out/share/bash-completion/completions
> +    cp shell-completions/gibo-completion.bash $out/share/bash-completion/completions

```suggestion
    installShellCompletion --bash shell-completions/gibo-completion.bash
```
