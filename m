From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Fri, 06 Oct 2023 18:00:52 +0000
Message-ID: <240329.rc1349159376@nixpkgs.nixlore.dev>
In-Reply-To: <240329.rc1349136721@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.rc1349136721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1349159376
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +buildPythonApplication rec {
> +  pname = "animdl";
> +  version = "1.7.24";
> +
> +  src = fetchFromGitHub {
> +    owner = "justfoolingaround";
> +    repo = "${pname}";

it's bad practice and semantically repo name is not the package name. the other derivations should be fixed as well.
