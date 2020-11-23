From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:13:40 +0000
Message-ID: <104662.rc528659966@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528659966
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libgestures/default.nix b/pkgs/os-specific/linux/libgestures/default.nix
> @@ -1,14 +1,16 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "libgestures-${version}";
> +  pname = "libgestures";
>    version = "2.0.1";
> +
>    src = fetchFromGitHub {
>      owner = "hugegreenbug";
>      repo = "libgestures";

```suggestion
    repo = pname;
```
