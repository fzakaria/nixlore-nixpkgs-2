From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniscript: init at unstable-20201104
Date: Mon, 18 Jan 2021 17:42:22 +0000
Message-ID: <102808.rc559720926@nixpkgs.nixlore.dev>
In-Reply-To: <102808.patch.c52b54f2a598@nixpkgs.nixlore.dev>
References: <102808@nixpkgs.nixlore.dev> <102808.patch.c52b54f2a598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102808#discussion_r559720926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/miniscript/default.nix b/pkgs/applications/blockchains/miniscript/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp miniscript $out/bin/miniscript
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
