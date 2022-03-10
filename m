From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hut: init at unstable-2022-03-02
Date: Thu, 10 Mar 2022 16:47:57 +0000
Message-ID: <162663.rc823934538@nixpkgs.nixlore.dev>
In-Reply-To: <162663.rc820279242@nixpkgs.nixlore.dev>
References: <162663@nixpkgs.nixlore.dev> <162663.rc820279242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162663#discussion_r823934538
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/hut/default.nix b/pkgs/applications/version-management/git-and-tools/hut/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postBuild = ''
> +    make $makeFlags completions doc/hut.1
> +  '';
> +
> +  preInstall = ''
> +    make $makeFlags install
> +  '';

what do you mean? there is nothing that I can send upstream as far as I can see
