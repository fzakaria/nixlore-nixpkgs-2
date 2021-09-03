From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] telescope:0.4.1 -> 0.5.1
Date: Fri, 03 Sep 2021 08:30:54 +0000
Message-ID: <136028.rc701705351@nixpkgs.nixlore.dev>
In-Reply-To: <136028.patch.8233b665c75b@nixpkgs.nixlore.dev>
References: <136028@nixpkgs.nixlore.dev> <136028.patch.8233b665c75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136028#discussion_r701705351
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/telescope/default.nix b/pkgs/applications/networking/browsers/telescope/default.nix
> @@ -10,11 +10,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "telescope";
> -  version = "0.4.1";
> +  version = "0.5.1";
>  
>    src = fetchurl {
>      url = "https://github.com/omar-polo/telescope/releases/download/${version}/telescope-${version}.tar.gz";

```suggestion
  src = fetchFromGitHub {
    owner = "omar-polo";
    repo = pname;
    rev = version;
```
