From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny: init at 1.6.1
Date: Sat, 28 Aug 2021 16:24:50 +0000
Message-ID: <136033.rc697889355@nixpkgs.nixlore.dev>
In-Reply-To: <136033.patch.a76dcd5293dc@nixpkgs.nixlore.dev>
References: <136033@nixpkgs.nixlore.dev> <136033.patch.a76dcd5293dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136033#discussion_r697889355
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny/default.nix b/pkgs/applications/networking/instant-messengers/cinny/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +    mkdir -p $out/
> +    cp -R . $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

Use with lib; here to avoid the lib. noise further down
