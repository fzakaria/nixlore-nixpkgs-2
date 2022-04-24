From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_0, bazel_0_26, bazel_0_29, bazel_1: remove
Date: Sun, 24 Apr 2022 07:27:24 +0000
Message-ID: <170056.rc857080505@nixpkgs.nixlore.dev>
In-Reply-To: <170056.rc857069146@nixpkgs.nixlore.dev>
References: <170056@nixpkgs.nixlore.dev> <170056.rc857069146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170056#discussion_r857080505
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
> @@ -1,6 +1,6 @@
>  { lib
>  , fetchFromGitHub
> -, bazel_0_26
> +, bazel

Thanks for working on this. I haven't used `dm-sonnet` for a while. Since its already broken, there is probably little harm in changing this. You could leave a comment mentioning that the last known-good bazel version is 0.26.

Would you mind removing me from the maintainers list?
