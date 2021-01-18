From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetpan: 1.9.3 -> 1.9.4
Date: Mon, 18 Jan 2021 17:09:23 +0000
Message-ID: <99332.rc559705089@nixpkgs.nixlore.dev>
In-Reply-To: <99332.patch.a38b1c698b91@nixpkgs.nixlore.dev>
References: <99332@nixpkgs.nixlore.dev> <99332.patch.a38b1c698b91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99332#discussion_r559705089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libetpan/default.nix b/pkgs/development/libraries/libetpan/default.nix
> @@ -1,31 +1,29 @@
> [...]
> -  nativeBuildInputs = [ libtool autoconf automake ];
> +  nativeBuildInputs = [ autoconf automake libtool pkg-config ];
>  
>    buildInputs = [ openssl ];
>  
>    configureScript = "./autogen.sh";
>  
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
