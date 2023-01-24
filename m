From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yark: init at 1.2.3
Date: Tue, 24 Jan 2023 01:30:35 +0000
Message-ID: <211269.rc1084743188@nixpkgs.nixlore.dev>
In-Reply-To: <211269.rc1084066083@nixpkgs.nixlore.dev>
References: <211269@nixpkgs.nixlore.dev> <211269.rc1084066083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211269#discussion_r1084743188
X-GitHub-Login: NickCao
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

@MostAwesomeDude would you like to open a followup PR adding yourself as a maintainer?
