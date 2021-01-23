From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgadu: 1.11.2 -> 1.12.2
Date: Sat, 23 Jan 2021 12:26:35 +0000
Message-ID: <110557.rc563146870@nixpkgs.nixlore.dev>
In-Reply-To: <110557.patch.171406507dfe@nixpkgs.nixlore.dev>
References: <110557@nixpkgs.nixlore.dev> <110557.patch.171406507dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110557#discussion_r563146870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgadu/default.nix b/pkgs/development/libraries/libgadu/default.nix
> @@ -1,19 +1,23 @@
> [...]
>    propagatedBuildInputs = [ zlib ];
> +  buildInputs = [ protobufc ];
> +  nativeBuildInputs = [ autoreconfHook ];
>  
>    meta = {
>      description = "A library to deal with gadu-gadu protocol (most popular polish IM protocol)";
> -    homepage = "http://toxygen.net/libgadu/";
> +    homepage = "https://libgadu.net/";

```suggestion
    homepage = "https://libgadu.net/index.en.html";
```
