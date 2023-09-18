From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: add version tests
Date: Mon, 18 Sep 2023 18:16:20 +0000
Message-ID: <255781.rc1329113723@nixpkgs.nixlore.dev>
In-Reply-To: <255781.patch.9830d92e3c39@nixpkgs.nixlore.dev>
References: <255781@nixpkgs.nixlore.dev> <255781.patch.9830d92e3c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255781#discussion_r1329113723
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -63,6 +63,11 @@ stdenv.mkDerivation {
>      $out/bin/${mainProgram} --version
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = _1password;
> +    version = "${version}";

this is the default
```suggestion
```
