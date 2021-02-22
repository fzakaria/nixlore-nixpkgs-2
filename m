From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Mon, 22 Feb 2021 17:24:42 +0000
Message-ID: <113994.rc580437161@nixpkgs.nixlore.dev>
In-Reply-To: <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r580437161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +, python3
> +, python3Packages
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "calibre-web";
> +  version = "0.6.11";
> +  src = fetchFromGitHub {

```suggestion
  version = "0.6.11";

  src = fetchFromGitHub {
```
