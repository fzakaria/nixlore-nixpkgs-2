From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstemmer: unstable-2017-03-02 -> 2.2.0
Date: Mon, 22 Aug 2022 02:18:06 +0000
Message-ID: <187815.rc950952982@nixpkgs.nixlore.dev>
In-Reply-To: <187815.patch.0a32d87be64f@nixpkgs.nixlore.dev>
References: <187815@nixpkgs.nixlore.dev> <187815.patch.0a32d87be64f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187815#discussion_r950952982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libstemmer/default.nix b/pkgs/development/libraries/libstemmer/default.nix
> @@ -1,17 +1,30 @@
> [...]
> +    runHook preInstall
> +    install -Dt $out/lib libstemmer.a
> +    install -Dt $out/include include/libstemmer.h
> +    runHook postInstall
> +  '';
>  
>    meta = with lib; {
>      description = "Snowball Stemming Algorithms";

New website: https://snowballstem.org/
