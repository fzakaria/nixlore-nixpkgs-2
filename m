From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 0.10.1 -> 1.0.0 (fixes CVE-2021-3028)
Date: Sun, 17 Jan 2021 14:55:24 +0000
Message-ID: <109569.rc559192581@nixpkgs.nixlore.dev>
In-Reply-To: <109569.patch.b706315dfc32@nixpkgs.nixlore.dev>
References: <109569@nixpkgs.nixlore.dev> <109569.patch.b706315dfc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109569#discussion_r559192581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -1,14 +1,14 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "esc";
> +    owner = "git-big-picture";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "0b0zdq7d7k7f6p3wwc799347fraphbr20rxd1ysnc4xi1cj4wpmi";
> +    sha256 = stdenv.lib.fakeSha256; # TODO

```suggestion
    sha256 = "14yf71iwgk78nw8w0bpijsnnl4vg3bvxsw3vvypxmbrc1nh0bdha";
```
