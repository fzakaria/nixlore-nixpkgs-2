From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomsocks: init at unstable-2023-04-05
Date: Sat, 22 Apr 2023 09:59:45 +0000
Message-ID: <224793.rc1174357400@nixpkgs.nixlore.dev>
In-Reply-To: <224793.patch.a5165e99c800@nixpkgs.nixlore.dev>
References: <224793@nixpkgs.nixlore.dev> <224793.patch.a5165e99c800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224793#discussion_r1174357400
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/phantomsocks/default.nix b/pkgs/tools/networking/phantomsocks/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "phantomsocks";
> +  version = "2023-03-16";

The versioning convention for unstable packages is `unstable-YYYY-MM-DD`
