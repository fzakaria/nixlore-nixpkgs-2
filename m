From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Thu, 01 Apr 2021 12:02:32 +0000
Message-ID: <117591.rc605598998@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc601898891@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc601898891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r605598998
X-GitHub-Login: s1341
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

Those are not the same as the SDK version... they are distinct. I don't believe we use the values anywhere. They just need to be defined.
