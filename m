From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hut: init at unstable-2022-03-02
Date: Thu, 10 Mar 2022 17:52:25 +0000
Message-ID: <162663.rc823995907@nixpkgs.nixlore.dev>
In-Reply-To: <162663.rc820279242@nixpkgs.nixlore.dev>
References: <162663@nixpkgs.nixlore.dev> <162663.rc820279242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162663#discussion_r823995907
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

Sry, I don't know what I had thought there. Commiting the generated manual page doesn't make sense. Everything fine.
