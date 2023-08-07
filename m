From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-terminal-exec: Init at 75fa03c9df3c96e16223f23b09f4d47e58a51233
Date: Mon, 07 Aug 2023 18:13:08 +0000
Message-ID: <244886.rc1286232649@nixpkgs.nixlore.dev>
In-Reply-To: <244886.patch.9f37bdf2879b@nixpkgs.nixlore.dev>
References: <244886@nixpkgs.nixlore.dev> <244886.patch.9f37bdf2879b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244886#discussion_r1286232649
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix b/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  mkdir -p $out/bin/
> +  cp xdg-terminal-exec $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Proposal for XDG terminal execution utility";
> +    homepage = "https://github.com/Vladimir-csp/xdg-terminal-exec";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
