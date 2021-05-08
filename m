From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hilbish: init at 0.4.0
Date: Sat, 08 May 2021 19:36:32 +0000
Message-ID: <121964.rc628788129@nixpkgs.nixlore.dev>
In-Reply-To: <121964.patch.b99ef3d4d81c@nixpkgs.nixlore.dev>
References: <121964@nixpkgs.nixlore.dev> <121964.patch.b99ef3d4d81c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121964#discussion_r628788129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/hilbish/default.nix b/pkgs/shells/hilbish/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An interactive Unix-like shell written in Go";
> +    changelog = "https://github.com/Hilbis/Hilbish/releases/tag/v${version}";
> +    homepage = "https://github.com/Hilbis/Hilbish";
> +    maintainers = with maintainers; [ fortuneteller2k ];
> +    license = licenses.mit;
> +    platforms = platforms.linux; # only officially supported on Linux

Does it work on darwin?
