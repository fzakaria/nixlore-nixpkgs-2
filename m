From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Tue, 27 Dec 2022 03:49:05 +0000
Message-ID: <207453.rc1057424117@nixpkgs.nixlore.dev>
In-Reply-To: <207453.patch.c3161d81bd54@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.patch.c3161d81bd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1057424117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgml/linuxdoc-tools/default.nix b/pkgs/tools/text/sgml/linuxdoc-tools/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "0.9.82";
> +  pname = "linuxdoc-tools";
> +
> +  src = fetchFromGitLab {
> +    rev = version;
> +    owner = "agmartin";
> +    repo = "linuxdoc-tools";

```suggestion
  pname = "linuxdoc-tools";
  version = "0.9.82";

  src = fetchFromGitLab {
    owner = "agmartin";
    repo = "linuxdoc-tools";
    rev = version;
```
