From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stochas: init at 1.3.4
Date: Fri, 25 Dec 2020 21:27:35 +0000
Message-ID: <107577.rc548913341@nixpkgs.nixlore.dev>
In-Reply-To: <107577.rc548890593@nixpkgs.nixlore.dev>
References: <107577@nixpkgs.nixlore.dev> <107577.rc548890593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107577#discussion_r548913341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/stochas/default.nix b/pkgs/applications/audio/stochas/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "1.3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "surge-synthesizer";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0b26mbj727dnygavz4kihnhmnnvwsr9l145w6kydq7bd7nwiw7lq";
> +    leaveDotGit = true; # for SURGE_VERSION

It is better for reproducibility to remove the .git directory. We can set the version maybe with this flag or through patching.
