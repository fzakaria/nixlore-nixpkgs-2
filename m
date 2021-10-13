From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpnpass: init at 0.1
Date: Wed, 13 Oct 2021 09:21:23 +0000
Message-ID: <141468.rc727868412@nixpkgs.nixlore.dev>
In-Reply-To: <141468.rc727836775@nixpkgs.nixlore.dev>
References: <141468@nixpkgs.nixlore.dev> <141468.rc727836775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141468#discussion_r727868412
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/alpnpass/default.nix b/pkgs/applications/networking/alpnpass/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildGoModule {
> +  pname = "alpnpass";
> +  version = "2021-08-09";
> +  src = fetchFromGitHub {

Added the newline. About the `unstable-`, I'd rather keep it as-is, see https://github.com/NixOS/nixpkgs/pull/141468#discussion_r727867744 below.
