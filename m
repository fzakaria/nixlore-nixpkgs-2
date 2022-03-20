From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: fix source revision tag
Date: Sun, 20 Mar 2022 17:47:30 +0000
Message-ID: <164995.rc830650624@nixpkgs.nixlore.dev>
In-Reply-To: <164995.patch.407d146d0677@nixpkgs.nixlore.dev>
References: <164995@nixpkgs.nixlore.dev> <164995.patch.407d146d0677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164995#discussion_r830650624
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwebp/default.nix b/pkgs/development/libraries/libwebp/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner  = "webmproject";
>      repo   = pname;
> -    rev    = version;
> +    rev    = "v" + version;

most common way to express this
```suggestion
    rev    = "v${version}";
```
