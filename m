From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Mon, 14 Mar 2022 17:51:46 +0000
Message-ID: <163582.rc826229856@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.7b4607f83fd9@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.7b4607f83fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r826229856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/s3gof3r/default.nix b/pkgs/tools/networking/s3gof3r/default.nix
> @@ -1,17 +1,24 @@
> [...]
> -  src = fetchgit {
> -    inherit rev;
> -    url = "https://github.com/rlmcpherson/s3gof3r";
> -    sha256 = "10banc8hnhxpsdmlkf9nc5fjkh1349bgpd9k7lggw3yih1rvmh7k";
> +  src = fetchFromGitHub {
> +    owner = "rlmcpherson";
> +    repo = "s3gof3r";
> +    rev = "31603a0dc94aefb822bfe2ceea75a6be6013b445";

```suggestion
    rev = "v${version}";
```
