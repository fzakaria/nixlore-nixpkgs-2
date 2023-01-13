From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.path.append: init
Date: Fri, 13 Jan 2023 10:10:15 +0000
Message-ID: <208887.rc1069182338@nixpkgs.nixlore.dev>
In-Reply-To: <208887.patch.eac2538707ee@nixpkgs.nixlore.dev>
References: <208887@nixpkgs.nixlore.dev> <208887.patch.eac2538707ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208887#discussion_r1069182338
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -94,6 +95,47 @@ let
>  
>  in /* No rec! Add dependencies on this file at the top. */ {
>  
> +  /* Append a subpath string to an absolute path value, the result is an absolute path value.
> +
> +    Like `path + ("/" + string)` but safer, because it errors for potentially unexpected results.
> +    More specifically, it checks that the first argument is a path value,
> +    and that the second argument is a valid subpath string, see `lib.path.subpath.isValid`.

Add a link to the manual section so it can be navigated to easily.
