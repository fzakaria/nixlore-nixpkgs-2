From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Init Treedome Package
Date: Sun, 03 Sep 2023 08:26:45 +0000
Message-ID: <253047.rc1314174915@nixpkgs.nixlore.dev>
In-Reply-To: <253047@nixpkgs.nixlore.dev>
References: <253047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253047#discussion_r1314174915
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/treedome/default.nix b/pkgs/applications/misc/treedome/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    cp -R target/release/bundle/deb/treedome_0.0.0_amd64/data/usr/share/** $out/share/
> +  '';
> +
> +  meta = with lib; {
> +    description = "A local-first, encrypted, note taking application with tree-like structures, all written and saved in markdown.";
> +    homepage = "https://gitlab.com/treedome/treedome";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ tengkuizdihar ];

Can you add `mainProgram = "treedome";` ?
