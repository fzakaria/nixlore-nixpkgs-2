From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_cmake-language-server:_0.1.2_=E2=86=92_0.1.3?=
Date: Mon, 04 Oct 2021 11:50:49 +0000
Message-ID: <140440.rc721287827@nixpkgs.nixlore.dev>
In-Reply-To: <140440.patch.6d7c2d3db3cb@nixpkgs.nixlore.dev>
References: <140440@nixpkgs.nixlore.dev> <140440.patch.6d7c2d3db3cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140440#discussion_r721287827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
> @@ -2,24 +2,41 @@
> [...]
>    disabled = !isPy3k;
>  
>    src = fetchFromGitHub {
>      owner = "openlawlibrary";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1v7x5598d6jg8ya0spqjma56y062rznwimsrp8nq6fkskqgfm0ds";
> +    hash = "sha256-zgQ5m198HMyFFrASSYCzn0EDLLeVy2j4LD0rEyEgahQ=";

```suggestion
    sha256 = "sha256-zgQ5m198HMyFFrASSYCzn0EDLLeVy2j4LD0rEyEgahQ=";
```
