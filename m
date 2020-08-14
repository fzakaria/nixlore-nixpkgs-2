From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroma: init at 0.8.0
Date: Fri, 14 Aug 2020 22:56:30 +0000
Message-ID: <95361.rc470897225@nixpkgs.nixlore.dev>
In-Reply-To: <95361.rc470887595@nixpkgs.nixlore.dev>
References: <95361@nixpkgs.nixlore.dev> <95361.rc470887595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95361#discussion_r470897225
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/chroma/default.nix b/pkgs/tools/text/chroma/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  vendorSha256 = "16cnc4scgkx8jan81ymha2q1kidm6hzsnip5mmgbxpqcc2h7hv9m";
> +
> +  subPackages = [ "cmd/chroma" ];
> +
> +  meta = with lib; {
> +    description = "A general purpose syntax highlighter in pure Go";

Right, fixed
