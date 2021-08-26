From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh: 0.8.9 -> 0.9.6
Date: Thu, 26 Aug 2021 18:56:48 +0000
Message-ID: <135821.rc696899276@nixpkgs.nixlore.dev>
In-Reply-To: <135821.patch.fe2ae59b167f@nixpkgs.nixlore.dev>
References: <135821@nixpkgs.nixlore.dev> <135821.patch.fe2ae59b167f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135821#discussion_r696899276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libssh/default.nix b/pkgs/development/libraries/libssh/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "libssh";
> -  version = "0.8.9";
> +  version = "0.9.6";
>  
>    src = fetchurl {
> -    url = "https://www.libssh.org/files/0.8/${pname}-${version}.tar.xz";
> -    sha256 = "09b8w9m5qiap8wbvz4613nglsynpk8hn0q9b929ny2y4l2fy2nc5";
> +    url = "https://www.libssh.org/files/0.9/${pname}-${version}.tar.xz";

```suggestion
    url = "https://www.libssh.org/files/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
```
