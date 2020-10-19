From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: init at 1.4.0
Date: Mon, 19 Oct 2020 12:53:24 +0000
Message-ID: <100350.rc507721460@nixpkgs.nixlore.dev>
In-Reply-To: <100350.patch.abb7f225ecbb@nixpkgs.nixlore.dev>
References: <100350@nixpkgs.nixlore.dev> <100350.patch.abb7f225ecbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100350#discussion_r507721460
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/ghorg/default.nix b/pkgs/applications/version-management/git-and-tools/ghorg/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  modSha256 = sha256:1lywbq8d4rrmzynh3dmncsy9hk0dxj157vj89fl2vl7vsmwwngp2;
> +
> +  preBuild = ''
> +    export HOME=$TMPDIR
> +    mkdir -p $HOME/.config/ghorg
> +    cp sample-conf.yaml $HOME/.config/ghorg/conf.yaml
> +  '';

Is this `preBuild` section still needed? If this is just for tests, it can be ignored for now.
