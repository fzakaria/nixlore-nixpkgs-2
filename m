From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: 0.96.2 -> 0.96.4
Date: Mon, 01 Feb 2021 23:44:25 +0000
Message-ID: <110150.rc568220229@nixpkgs.nixlore.dev>
In-Reply-To: <110150.rc568188030@nixpkgs.nixlore.dev>
References: <110150@nixpkgs.nixlore.dev> <110150.rc568188030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110150#discussion_r568220229
X-GitHub-Login: ryantm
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

I guess that's what `nix build` outputs these days. It should be okay because nixpkgs nix minver supports reading it.
