From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGraalvmNativeImage: init
Date: Tue, 23 Nov 2021 16:29:21 +0000
Message-ID: <147136.rc755308724@nixpkgs.nixlore.dev>
In-Reply-To: <147136.rc755267140@nixpkgs.nixlore.dev>
References: <147136@nixpkgs.nixlore.dev> <147136.rc755267140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147136#discussion_r755308724
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 ${executable} -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

You're absolutely right. Fixing it.
