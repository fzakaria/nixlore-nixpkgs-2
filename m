From: "andres-nav" <andres-nav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Sun, 28 May 2023 12:11:59 +0000
Message-ID: <233506.rc1208531755@nixpkgs.nixlore.dev>
In-Reply-To: <233506.rc1208497206@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev> <233506.rc1208497206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#discussion_r1208531755
X-GitHub-Login: andres-nav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, gcc_multi

Oh, interesting. Sorry for the confusion. After doing some research, you are correct.  I will fix it. And thank you, I am still learning to package software. I have a lot to learn!
