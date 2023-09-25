From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Mon, 25 Sep 2023 01:47:12 +0000
Message-ID: <256884.rc1335305073@nixpkgs.nixlore.dev>
In-Reply-To: <256884.r1641201861@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev> <256884.r1641201861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1335305073
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/justbuild/default.nix b/pkgs/development/tools/build-managers/justbuild/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +  buildInputs = [
> +    python3
> +    grpc
> +    libgit2
> +    openssl
> +    protobuf3_23
> +  ];
> +

For the below build steps, add significant comments to explain how we arrived at them (e.g. linking to upstream documentation such as [`INSTALL.md`](https://github.com/just-buildsystem/justbuild/blob/master/INSTALL.md) or explaining it here), so that it's easier for others to help when future updates are needed.
