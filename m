From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] functiontrace-server: init at 0.5.2
Date: Sat, 01 Apr 2023 03:02:29 +0000
Message-ID: <223682.rc1155046722@nixpkgs.nixlore.dev>
In-Reply-To: <223682.patch.7f14501e42c9@nixpkgs.nixlore.dev>
References: <223682@nixpkgs.nixlore.dev> <223682.patch.7f14501e42c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223682#discussion_r1155046722
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/functiontrace-server/default.nix b/pkgs/development/tools/functiontrace-server/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  cargoHash = "sha256-3tLjW7yiS1dNsV81KUZbfN2pvYT9kqiC62nWFid2NH8=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin
> +    [ darwin.apple_sdk.frameworks.CoreFoundation ];
> +
> +  meta = with lib; {
> +    description =
> +      "The server component that FunctionTrace (functiontrace.com) clients will spawn and connect to";

The description is too lengthy IMO (and with little information), what about: `FunctionTrace graphical python profiler server`
