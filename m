From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: init at 0.0-2172-g238b6df6
Date: Sun, 28 Aug 2022 23:08:07 +0000
Message-ID: <186224.rc956793743@nixpkgs.nixlore.dev>
In-Reply-To: <186224.rc956723977@nixpkgs.nixlore.dev>
References: <186224@nixpkgs.nixlore.dev> <186224.rc956723977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186224#discussion_r956793743
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/verible/default.nix b/pkgs/development/tools/verible/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  # a build string. Otherwise it would attempt to extract it from .git/.
> +  GIT_DATE = "2022-08-08";
> +  GIT_VERSION = version;
> +
> +  src = fetchFromGitHub {
> +    owner = "chipsalliance";
> +    repo = "verible";
> +    rev = version;

Done.
