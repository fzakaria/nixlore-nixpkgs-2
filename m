From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Thu, 23 Feb 2023 00:23:02 +0000
Message-ID: <163082.rc1115133188@nixpkgs.nixlore.dev>
In-Reply-To: <163082.patch.f163a047f593@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev> <163082.patch.f163a047f593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#discussion_r1115133188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/zeyple/default.nix b/pkgs/misc/zeyple/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "cc125b7";
> +
> +  format = "other";
> +
> +  src = fetchFromGitHub {
> +    owner = "infertux";
> +    repo = "zeyple";
> +    rev = "${version}";

This must use a full git hash
