From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rocmPackages: rpp, mivisionx, meta package sets"
Date: Fri, 13 Oct 2023 02:48:24 +0000
Message-ID: <260708.rc1357694527@nixpkgs.nixlore.dev>
In-Reply-To: <260708.rc1357368047@nixpkgs.nixlore.dev>
References: <260708@nixpkgs.nixlore.dev> <260708.rc1357368047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260708#discussion_r1357694527
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/unstable.nix b/pkgs/development/libraries/rapidjson/unstable.nix
> @@ -1,50 +0,0 @@
> [...]
> -  doCheck = !stdenv.hostPlatform.isStatic && !stdenv.isDarwin;
> -
> -  meta = with lib; {
> -    description = "Fast JSON parser/generator for C++ with both SAX/DOM style API";
> -    homepage = "http://rapidjson.org/";
> -    license = licenses.mit;
> -    platforms = platforms.unix;
> -    maintainers = with maintainers; [ Madouura ];

Yeah I quickly noticed my mistake and closed this PR.
