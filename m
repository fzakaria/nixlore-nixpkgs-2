From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 1.0.0 -> 2.0.1
Date: Mon, 17 May 2021 21:21:32 +0000
Message-ID: <98983.rc633877270@nixpkgs.nixlore.dev>
In-Reply-To: <98983.rc633716667@nixpkgs.nixlore.dev>
References: <98983@nixpkgs.nixlore.dev> <98983.rc633716667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98983#discussion_r633877270
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix
> @@ -1,92 +1,28 @@
> [...]
> -      sed -e 's:go_register_toolchains():go_register_toolchains(go_version = "host"):g' -i WORKSPACE
> -    '';
> -
> -    installPhase = ''
> -      install -Dm755 bazel-bin/*_pure_stripped/bazel-remote $out/bin/bazel-remote
> -    '';
> -  };
> +  doCheck = false;

Presumably cause they don’t work? I wouldn’t give too much thought about this.
