From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow, tensorboard, tensorboard-data-server
Date: Fri, 14 Jul 2023 12:00:02 +0000
Message-ID: <243066.rc1263653610@nixpkgs.nixlore.dev>
In-Reply-To: <243066.rc1261103754@nixpkgs.nixlore.dev>
References: <243066@nixpkgs.nixlore.dev> <243066.rc1261103754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243066#discussion_r1263653610
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -98,7 +98,7 @@ let
>  
>    tfFeature = x: if x then "1" else "0";
>  
> -  version = "2.11.1";

> That solves the problem with the hash, but I am experiencing problems with bazel:

This is a pretty hard package you chose to update as a 1st time contribution to Nixpkgs! Please push your updated hash changes here, and rewrite the Git commit history such that each update is on it's own commit, with commit titles as described in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?rgh-link-date=2023-07-12T12%3A28%3A51Z). Hopefully the maintainers will be able to help at some point. I'm sorry I can't help any further - I'm clueless as for anything bazel related.
