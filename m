From: "akino11111" <akino11111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: 1.1.9 -> 1.1.11
Date: Tue, 08 Jun 2021 05:32:05 +0000
Message-ID: <126146.rc647122540@nixpkgs.nixlore.dev>
In-Reply-To: <126146.rc647084473@nixpkgs.nixlore.dev>
References: <126146@nixpkgs.nixlore.dev> <126146.rc647084473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126146#discussion_r647122540
X-GitHub-Login: akino11111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zchunk/default.nix b/pkgs/development/libraries/zchunk/default.nix
> @@ -11,15 +11,15 @@
> [...]
>    outputs = [ "out" "lib" "dev" ];
>  
>    src = fetchFromGitHub {
>      owner = "zchunk";
>      repo = pname;
>      rev = version;
> -    hash = "sha256-MqnHtqOjLl6R5GZ4f2UX1iLoO9FUT2IfZlSN58wW8JA=";
> +    sha256 = "1x7nrrhcafml6sgqr5h73v3hlcyq2275npngik4j6kr7wlj9dsmg";

Changed to hash
