From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] replay-io: init at 20220516-372662e7c79d-a9c63f38ea9b, replay-node-cli: init at 20220506-096c12cb47eb-a1d05f422dff
Date: Tue, 31 May 2022 20:10:17 +0000
Message-ID: <166813.rc886088860@nixpkgs.nixlore.dev>
In-Reply-To: <166813.rc858127759@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev> <166813.rc858127759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813#discussion_r886088860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +      ln -s $out/opt/replay-node/node $out/bin/replay-node
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +      description =
> +        "Event-driven I/O framework for the V8 JavaScript engine, patched for replay";

I would suggest to use nixpkgs-fmt which does not enforce stupidly short line lengths without any configurations to turn it off.
