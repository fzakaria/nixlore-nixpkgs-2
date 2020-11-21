From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ctrlr: init at 5.3.201
Date: Sat, 21 Nov 2020 05:28:58 +0000
Message-ID: <104396.rc528075521@nixpkgs.nixlore.dev>
In-Reply-To: <104396.rc528017526@nixpkgs.nixlore.dev>
References: <104396@nixpkgs.nixlore.dev> <104396.rc528017526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104396#discussion_r528075521
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pname = "ctrlr";
> +  version = "5.3.201";
> +
> +  src = fetchFromGitHub {
> +    owner = "RomanKubiak";
> +    repo = "ctrlr";
> +    # Scripts/git-revision.sh
> +    rev = "179e457a5280566df65645b49bebf6b424c3f4ca";

@SuperSandro2000 Thanks for review. The reason is that the panel developers make their panels using 5.3.201 listed on ctrlr website
Otherwise I would like to use 6.0.35, here is PR https://github.com/NixOS/nixpkgs/pull/81493
