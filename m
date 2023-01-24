From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 20:05:37 +0000
Message-ID: <212328.rc1085865071@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085854751@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085854751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085865071
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cipd/default.nix b/pkgs/development/tools/cipd/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    chmod +x $out/bin/cipd
> +  '';
> +
> +  passthru = { inherit depot_tools; };
> +
> +  meta = with lib; {
> +    broken = !(builtins.hasAttr "${cipd.platform}" cipd.hashes);
> +    description = "Chrome Infrastructure Package Deployment";

Done
