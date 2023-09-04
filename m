From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Init Treedome Package
Date: Mon, 04 Sep 2023 07:48:03 +0000
Message-ID: <253047.rc1314559781@nixpkgs.nixlore.dev>
In-Reply-To: <253047@nixpkgs.nixlore.dev>
References: <253047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253047#discussion_r1314559781
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/treedome/default.nix b/pkgs/applications/misc/treedome/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    cp target/release/bundle/deb/treedome_0.0.0_amd64/data/usr/bin/treedome $out/bin/treedome
> +    cp -R target/release/bundle/deb/treedome_0.0.0_amd64/data/usr/share/** $out/share/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A local-first, encrypted, note taking application with tree-like structures, all written and saved in markdown.";

The description should not include a period at the end. See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
