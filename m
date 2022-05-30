From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.authheaders: remove backport ipaddress
Date: Mon, 30 May 2022 16:19:11 +0000
Message-ID: <175415.rc884970937@nixpkgs.nixlore.dev>
In-Reply-To: <175415.patch.9b5f0f914b79@nixpkgs.nixlore.dev>
References: <175415@nixpkgs.nixlore.dev> <175415.patch.9b5f0f914b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175415#discussion_r884970937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authheaders/default.nix b/pkgs/development/python-modules/authheaders/default.nix
> @@ -11,12 +11,12 @@ buildPythonPackage rec {
> [...]
> -  propagatedBuildInputs = [ authres dnspython dkimpy publicsuffix2 ]
> -                          ++ lib.optional isPy27 ipaddress;
> +  propagatedBuildInputs = [ authres dnspython dkimpy publicsuffix2 ];
>  
>    meta = {
>      description = "Python library for the generation of email authentication headers";
>      homepage = "https://github.com/ValiMail/authentication-headers";
>      license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
