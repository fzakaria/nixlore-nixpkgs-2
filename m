From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Wed, 05 May 2021 07:34:16 +0000
Message-ID: <121706.rc626328374@nixpkgs.nixlore.dev>
In-Reply-To: <121706.rc626124761@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev> <121706.rc626124761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#discussion_r626328374
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kratos/default.nix b/pkgs/applications/misc/kratos/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoModule rec {
> +  pname = "kratos";
> +  version = "v0.6.0-alpha.1.pre.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ory";
> +    repo = "kratos";
> +    rev = "fa7fa701051c819ac74c919bc52721c57f662fb8";

Fixed, thanks!
