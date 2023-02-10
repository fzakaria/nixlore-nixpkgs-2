From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Fri, 10 Feb 2023 01:32:59 +0000
Message-ID: <215551.rc1102188142@nixpkgs.nixlore.dev>
In-Reply-To: <215551.rc1101924170@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.rc1101924170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1102188142
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "blkhash";
> +
> +  src = fetchFromGitLab {
> +    owner = "nirs";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "+7SIZdvkdMYVgeklbqU0MHKc1VJnk9opqhsCmkg6bcI=";
> +  };

It downloads the tarball with the source code :)
