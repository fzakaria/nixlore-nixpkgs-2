From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stochas: init at 1.3.4
Date: Fri, 25 Dec 2020 16:31:34 +0000
Message-ID: <107577.rc548890593@nixpkgs.nixlore.dev>
In-Reply-To: <107577.patch.4dc9fff596a7@nixpkgs.nixlore.dev>
References: <107577@nixpkgs.nixlore.dev> <107577.patch.4dc9fff596a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107577#discussion_r548890593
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

Can we set this with ``cmake -B build -DSTOCHAS_VERSION=xxx``? https://github.com/surge-synthesizer/stochas/blob/main/CMakeLists.txt#L6
``
