From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnet: 1.2 -> 1.3
Date: Wed, 11 Oct 2023 04:42:49 +0000
Message-ID: <260295.rc1354063950@nixpkgs.nixlore.dev>
In-Reply-To: <260295.patch.5984a6e50559@nixpkgs.nixlore.dev>
References: <260295@nixpkgs.nixlore.dev> <260295.patch.5984a6e50559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260295#discussion_r1354063950
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnet/default.nix b/pkgs/development/libraries/libnet/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.3";
>  
>    src = fetchFromGitHub {
>      owner = "sam-github";
>      repo = "libnet";
>      rev = "v${version}";
> -    sha256 = "sha256-Y/wd9c4whUbfpvWvKzJV6vJN3AlA14XBejchRG6wBc4=";
> +    sha256 = "sha256-P3LaDMMNPyEnA8nO1Bm7H0mW/hVBr0cFdg+p2JmWcGI=";

non-blocking
```suggestion
    hash = "sha256-P3LaDMMNPyEnA8nO1Bm7H0mW/hVBr0cFdg+p2JmWcGI=";
```
