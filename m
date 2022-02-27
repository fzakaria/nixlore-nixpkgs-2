From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: 2.7.0 -> 2.7.1
Date: Sun, 27 Feb 2022 01:33:32 +0000
Message-ID: <161589.rc815375280@nixpkgs.nixlore.dev>
In-Reply-To: <161589.rc815254550@nixpkgs.nixlore.dev>
References: <161589@nixpkgs.nixlore.dev> <161589.rc815254550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161589#discussion_r815375280
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -185,7 +185,7 @@ let
>        owner = "tensorflow";
>        repo = "tensorflow";
>        rev = "v${version}";
> -      sha256 = "sha256-n7jRDPeXsyq4pEWSWmOCas4c8VsArIKlCuwvSU/Ro/c=";
> +      sha256 = "1qwzbqq899swrwrwmm6z7mq9sc55gyh0r4ca0mcnchbvn7w0qbkh";

You are right. It did not occur to me that the hash may not change in a minor update (it did in the past). Thank you for checking. I did just check that the `python3Packages.tensorflow.deps` builds on darwin.
