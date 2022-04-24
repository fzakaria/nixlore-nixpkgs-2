From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_0, bazel_0_26, bazel_0_29, bazel_1: remove
Date: Sun, 24 Apr 2022 05:40:07 +0000
Message-ID: <170056.rc857069146@nixpkgs.nixlore.dev>
In-Reply-To: <170056@nixpkgs.nixlore.dev>
References: <170056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170056#discussion_r857069146
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
> @@ -1,6 +1,6 @@
>  { lib
>  , fetchFromGitHub
> -, bazel_0_26
> +, bazel

@timokau I've switched this from using the super old pinned version of bazel without updating the package since it's broken. Given that it's related to tensorflow I assume dm-sonnet would be fine using whichever version of bazel tensorflow is building with. Let me know if that assumption is wrong.
