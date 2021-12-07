From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pulsar-client-cpp
Date: Tue, 07 Dec 2021 19:25:31 +0000
Message-ID: <146913.rc764298104@nixpkgs.nixlore.dev>
In-Reply-To: <146913.rc759586267@nixpkgs.nixlore.dev>
References: <146913@nixpkgs.nixlore.dev> <146913.rc759586267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146913#discussion_r764298104
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pulsar-client-cpp/default.nix b/pkgs/development/libraries/pulsar-client-cpp/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    cmakeFlags = [
> +      "-DBUILD_TESTS=OFF"
> +      "-DBUILD_PYTHON_WRAPPER=OFF"
> +      "-DClangTools_PATH=${clang-tools}/bin"
> +    ];
> +
> +    patches = [ ./reader_configuration_includes.diff ];

I actually did a PR: https://github.com/apache/pulsar/pull/12966

But, I'm not sure how to integrate it.
