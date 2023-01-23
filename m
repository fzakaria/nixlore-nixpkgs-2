From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yark: init at 1.2.3
Date: Mon, 23 Jan 2023 13:36:54 +0000
Message-ID: <211269.rc1084066083@nixpkgs.nixlore.dev>
In-Reply-To: <211269.patch.1f1d1cf5a585@nixpkgs.nixlore.dev>
References: <211269@nixpkgs.nixlore.dev> <211269.patch.1f1d1cf5a585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211269#discussion_r1084066083
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yark/default.nix b/pkgs/development/python-modules/yark/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # There aren't any unit tests. If test discovery runs, it will crash, halting the build.
> +  # When upstream adds unit tests, please configure them here. Thanks! ~ C.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "YouTube archiving made simple";
> +    homepage = "https://github.com/Owez/yark";
> +    license = licenses.mit;

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes requires `meta.maintainers must be set.`
