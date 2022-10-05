From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add support for pname+version to fetchzip/fetchurl
Date: Wed, 05 Oct 2022 11:43:53 +0000
Message-ID: <194425.rc987827815@nixpkgs.nixlore.dev>
In-Reply-To: <194425.patch.1fd6cf192a84@nixpkgs.nixlore.dev>
References: <194425@nixpkgs.nixlore.dev> <194425.patch.1fd6cf192a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194425#discussion_r987827815
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -57,6 +57,11 @@ in
>    # first element of `urls').
>    name ? ""
>  
> +  # for versioned downloads optionally take pname + version.
> +  # if name is set that is preferred

What «that» is preferred? Doesn't later code prefer `pname` and `version` by putting them into the first branch to check?

(I agree with what the code does, and I don't have problems with not having this line of the comment at all, I just fail to understand it as written)
