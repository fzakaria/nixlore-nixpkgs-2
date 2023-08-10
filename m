From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Thu, 10 Aug 2023 19:09:18 +0000
Message-ID: <212328.rc1290572579@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1290562519@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1290562519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1290572579
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +        inherit version hash;
> +
> +        dart = dart.override {
> +          version = dartVersion;
> +          sources = {
> +            "${dartVersion}-x86_64-linux" = fetchzip {
> +              url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-linux-x64-release.zip";
> +              sha256 = dartHash.x86_64-linux;

Done
