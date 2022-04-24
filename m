From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_0, bazel_0_26, bazel_0_29, bazel_1: remove
Date: Sun, 24 Apr 2022 08:24:54 +0000
Message-ID: <170056.rc857088405@nixpkgs.nixlore.dev>
In-Reply-To: <170056.rc857069146@nixpkgs.nixlore.dev>
References: <170056@nixpkgs.nixlore.dev> <170056.rc857069146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170056#discussion_r857088405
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

Sure I can do that in a separate PR, you're the only maintainer though, should we delete the package? It's only used in `graph_nets` of which you're maintainer, should we remove that package too?
