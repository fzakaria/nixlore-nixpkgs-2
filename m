From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokio-console: 0.1.7 -> 0.1.9
Date: Mon, 14 Aug 2023 05:24:01 +0000
Message-ID: <248948.rc1292984170@nixpkgs.nixlore.dev>
In-Reply-To: <248948.rc1292869919@nixpkgs.nixlore.dev>
References: <248948@nixpkgs.nixlore.dev> <248948.rc1292869919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248948#discussion_r1292984170
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tokio-console/default.nix b/pkgs/development/tools/tokio-console/default.nix
> @@ -6,19 +6,21 @@
> [...]
> +  version = "0.1.9";
>  
>    src = fetchFromGitHub {
>      owner = "tokio-rs";
>      repo = "console";
>      rev = "tokio-console-v${version}";
> -    sha256 = "sha256-yTNLKpBkzzN0X73CjN/UXRGjAGOnCCgJa6A6loA6baM=";
> +    sha256 = "sha256-zISgEhUmAfHErq4AelbnSwtKjtxYH//pbLUAlPKxQYk=";

Done.

Is `sha256` not supposed to be used anymore?
It's not deprecated and used in lots of derivations.
