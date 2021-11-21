From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: init at 0.73.0
Date: Sun, 21 Nov 2021 17:07:11 +0000
Message-ID: <141763.rc753828512@nixpkgs.nixlore.dev>
In-Reply-To: <141763.patch.7786defb2f1b@nixpkgs.nixlore.dev>
References: <141763@nixpkgs.nixlore.dev> <141763.patch.7786defb2f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141763#discussion_r753828512
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/semgrep/default.nix b/pkgs/development/tools/semgrep/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mkdir -p $out/bin
> +    cp * $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Ligthweight static analysis for many languages";

nit: Lightweight
