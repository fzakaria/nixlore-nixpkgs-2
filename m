From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastd: v18 -> v19
Date: Sat, 23 May 2020 07:55:20 +0000
Message-ID: <88630.rc429524836@nixpkgs.nixlore.dev>
In-Reply-To: <88630.patch.e816880c8fec@nixpkgs.nixlore.dev>
References: <88630@nixpkgs.nixlore.dev> <88630.patch.e816880c8fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88630#discussion_r429524836
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/fastd/default.nix b/pkgs/tools/networking/fastd/default.nix
> @@ -1,14 +1,15 @@
> [...]
> +  version = "19";
>  
> -  src = fetchgit {
> -    url = "git://git.universe-factory.net/fastd";
> +  src = fetchFromGitHub {
> +    owner  = "Neoraider";
> +    repo = "fastd";
>      rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
