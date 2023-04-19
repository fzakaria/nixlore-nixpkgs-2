From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papeer: init at 0.7.0
Date: Wed, 19 Apr 2023 14:48:42 +0000
Message-ID: <212803.rc1171459832@nixpkgs.nixlore.dev>
In-Reply-To: <212803.rc1170735214@nixpkgs.nixlore.dev>
References: <212803@nixpkgs.nixlore.dev> <212803.rc1170735214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212803#discussion_r1171459832
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/papeer/default.nix b/pkgs/tools/text/papeer/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "papeer";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "lapwat";
> +    repo = pname;

I don't know about the shut-up-ghost but people tend to copy-paste package expressions and I like the way this breaks when src hasn't been updated.
