From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build omnisharp-roslyn from source
Date: Sat, 10 Jul 2021 15:09:32 +0000
Message-ID: <126487.rc667350577@nixpkgs.nixlore.dev>
In-Reply-To: <126487.rc667338618@nixpkgs.nixlore.dev>
References: <126487@nixpkgs.nixlore.dev> <126487.rc667338618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126487#discussion_r667350577
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -1,42 +1,104 @@
> [...]
> -    makeWrapper ${mono}/bin/mono $out/bin/omnisharp \
> -    --add-flags "$out/src/OmniSharp.exe"
> +    makeWrapper ${mono6}/bin/mono $out/bin/omnisharp \
> +      --prefix PATH : ${dotnet-sdk}/bin \
> +      --add-flags "$out/src/OmniSharp.exe"
>    '';
> 
>    meta = with lib; {

Sure, done.
