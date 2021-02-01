From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.srsly: 2.3.2 -> 2.4.0
Date: Mon, 01 Feb 2021 14:36:54 +0000
Message-ID: <111566.rc567871732@nixpkgs.nixlore.dev>
In-Reply-To: <111566.rc567844483@nixpkgs.nixlore.dev>
References: <111566@nixpkgs.nixlore.dev> <111566.rc567844483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111566#discussion_r567871732
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srsly/default.nix b/pkgs/development/python-modules/srsly/default.nix
> @@ -12,17 +13,19 @@
> [...]
>  
>    nativeBuildInputs = [ cython ];
>  
> +  propagatedBuildInputs = [ catalogue ];
> +
>    checkInputs = [
>      mock
>      numpy

Unfortunately, they still don't :(.

I did check the test dependencies, and they are still up to date. In the past reviewers have told me to keep the dependencies around in such cases as documentation. (Don't remember which PRs.)

I can remove them as well, fine either way by me.
