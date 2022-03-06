From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hut: init at unstable-2022-03-02
Date: Sun, 06 Mar 2022 19:54:07 +0000
Message-ID: <162663.rc820279242@nixpkgs.nixlore.dev>
In-Reply-To: <162663.patch.09a1998f2887@nixpkgs.nixlore.dev>
References: <162663@nixpkgs.nixlore.dev> <162663.patch.09a1998f2887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162663#discussion_r820279242
X-GitHub-Login: auroraanna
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

Shouldn't this be put into the source repo?
