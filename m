From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ctrlr: init at 5.3.201
Date: Fri, 20 Nov 2020 23:08:56 +0000
Message-ID: <104396.rc528017526@nixpkgs.nixlore.dev>
In-Reply-To: <104396.patch.2d47131a3fec@nixpkgs.nixlore.dev>
References: <104396@nixpkgs.nixlore.dev> <104396.patch.2d47131a3fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104396#discussion_r528017526
X-GitHub-Login: SuperSandro2000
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

Please track the 6.0 release except if there is a good reason not to.
