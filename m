From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: 0.96.2 -> 0.96.4
Date: Mon, 01 Feb 2021 22:35:07 +0000
Message-ID: <110150.rc568188030@nixpkgs.nixlore.dev>
In-Reply-To: <110150.patch.a4e11f987b94@nixpkgs.nixlore.dev>
References: <110150@nixpkgs.nixlore.dev> <110150.patch.a4e11f987b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110150#discussion_r568188030
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
> @@ -17,13 +17,13 @@
> [...]
> +  version = "0.96.4";
>  
>    src = fetchFromGitHub {
>      owner = "clangen";
>      repo = pname;
>      rev = version;
> -    sha256 = "1vvc8295yadprfqpmk9i43ghymgsqxsg8zfx3p5i86a8xrdhd9vn";
> +    sha256 = "sha256-DYLLnmRHEK2nJUbJfJUDcA8qHZq+qZpHS5ei8qUGmFA=";

@ryantm this isn't the type of hash I generally expect to see from the bot... am I wrong about that?
