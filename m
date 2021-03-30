From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Tue, 30 Mar 2021 15:42:39 +0000
Message-ID: <117591.rc604216220@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc601898891@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc601898891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r604216220
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -0,0 +1,137 @@
> [...]
> + */
> +#define __NDK_BUILD__ 7026061
> +
> +/**
> + * Set to 1 if this is a canary build, 0 if not.
> + */
> +#define __NDK_CANARY__ 0
> +END

Yes, and also I believe the `__NDK_MAJOR__` and `__NDK_MINOR__` can be gotten from the `stdenv.hostPlatform.sdkVer`?
