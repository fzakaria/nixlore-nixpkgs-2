From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 13:52:25 +0000
Message-ID: <109393.rc563155182@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc562534222@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc562534222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563155182
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  # this intentionally reproduces the same directory structure as it
> +  # is in the upstream repo, but only copies the files that are
> +  # needed.
> +  buildCommand = ''
> +    mkdir -p $out/lib/systemd/system
> +    mkdir -p $out/packaging/nix
> +    sed -e 's|ExecStart=.*||' \

(i pushed what i have locally)
