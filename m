From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: 1.1.9 -> 1.1.11
Date: Tue, 08 Jun 2021 03:36:54 +0000
Message-ID: <126146.rc647085820@nixpkgs.nixlore.dev>
In-Reply-To: <126146.rc647084473@nixpkgs.nixlore.dev>
References: <126146@nixpkgs.nixlore.dev> <126146.rc647084473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126146#discussion_r647085820
X-GitHub-Login: rb2k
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

Hey @AndersonTorres!

I tried to understand the whole "when to use hash and when to use sha256" by looking at [the manual for fetchfromgithub](https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub) it just mentions 'sha256' as an argument.

Why is hash preferred?
