From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screentest: init at unstable-2021-05-10
Date: Fri, 28 Jul 2023 22:26:08 +0000
Message-ID: <244757.rc1278135207@nixpkgs.nixlore.dev>
In-Reply-To: <244757.rc1277942325@nixpkgs.nixlore.dev>
References: <244757@nixpkgs.nixlore.dev> <244757.rc1277942325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244757#discussion_r1278135207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/screentest/default.nix b/pkgs/applications/graphics/screentest/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [ gtk2 ];
> +
> +  meta = with lib; {
> +    description = "A simple screen testing tool";
> +    homepage = "https://github.com/TobiX/screentest";
> +    changelog = "https://github.com/TobiX/screentest/blob/${src.rev}/NEWS";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ evils ];

that doesn't really matter except the finalAttrs part
