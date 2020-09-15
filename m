From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino2: 2.1.7 -> 2.2.2
Date: Tue, 15 Sep 2020 01:21:32 +0000
Message-ID: <97914.rc488325724@nixpkgs.nixlore.dev>
In-Reply-To: <97914.patch.d8bc3fa196ce@nixpkgs.nixlore.dev>
References: <97914@nixpkgs.nixlore.dev> <97914.patch.d8bc3fa196ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97914#discussion_r488325724
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -2,12 +2,12 @@
>  
>  mkDerivation rec {
>    pname = "chatterino2";
> -  version = "2.1.7";
> +  version = "2.2.2";
>    src = fetchFromGitHub {
>      owner = "fourtf";

The repo is now hosted at https://github.com/Chatterino/chatterino2, so I think this should be updated to reflect that (as well as the `meta.homepage` below).

```suggestion
    owner = "Chatterino";
```
