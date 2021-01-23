From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-secrets: 0.12.4 -> 0.14.3
Date: Sat, 23 Jan 2021 21:38:55 +0000
Message-ID: <107820.rc563202614@nixpkgs.nixlore.dev>
In-Reply-To: <107820.patch.05d29b355ecf@nixpkgs.nixlore.dev>
References: <107820@nixpkgs.nixlore.dev> <107820.patch.05d29b355ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107820#discussion_r563202614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyahocorasick/default.nix b/pkgs/development/python-modules/pyahocorasick/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pyahocorasick";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "WojciechMula";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
