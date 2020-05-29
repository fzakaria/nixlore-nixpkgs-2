From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: init at 0.4.1
Date: Fri, 29 May 2020 06:45:28 +0000
Message-ID: <89070.rc432285968@nixpkgs.nixlore.dev>
In-Reply-To: <89070.patch.c0810058bee7@nixpkgs.nixlore.dev>
References: <89070@nixpkgs.nixlore.dev> <89070.patch.c0810058bee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89070#discussion_r432285968
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanopb/default.nix b/pkgs/development/libraries/nanopb/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    chmod +x $out/bin/protoc-gen-nanopb
> +  '';
> +
> +  passthru.tests = {
> +    simple-proto2 = callPackage ./test-simple-proto2 {};
> +    simple-proto3 = callPackage ./test-simple-proto3 {};
> +    message-with-annotations = callPackage ./test-message-with-annotations {};
> +    message-with-options = callPackage ./test-message-with-options {};

I think @Profpatsch had a similar idea once.
