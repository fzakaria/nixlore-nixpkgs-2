From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Fri, 15 Jan 2021 22:54:52 +0000
Message-ID: <109477.rc558634538@nixpkgs.nixlore.dev>
In-Reply-To: <109477.rc558619506@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.rc558619506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r558634538
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -1,87 +1,34 @@
> [...]
> +    };
> +    "${version}-aarch64-linux" = fetchurl {
> +      url = "${base}/stable/release/${version}/sdk/dartsdk-linux-${aarch64}-release.zip";
> +      sha256 = "04743g0z8fcv757jlcrbf6v8m3f0fz5smjmv9n4a6fprfzj8bw0k";
> +    };
> +  }
> +}:
>  with stdenv.lib;

Also removed it from `flutter.nix` file.
