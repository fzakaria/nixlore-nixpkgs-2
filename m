From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldapdomaindump: init at 0.9.3
Date: Fri, 01 Jan 2021 18:49:22 +0000
Message-ID: <108135.rc550795203@nixpkgs.nixlore.dev>
In-Reply-To: <108135.patch.a23645d29b29@nixpkgs.nixlore.dev>
References: <108135@nixpkgs.nixlore.dev> <108135.patch.a23645d29b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108135#discussion_r550795203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ldapdomaindump/default.nix b/pkgs/tools/security/ldapdomaindump/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +buildPythonApplication rec {
> +  pname = "ldapdomaindump";
> +  version = "0.9.3";
> +
> +  src = fetchPypi {
> +    inherit pname;
> +    inherit version;

```suggestion
    inherit pname version;
```
