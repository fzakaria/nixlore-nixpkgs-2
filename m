From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysaml2: 5.0.0 -> 6.5.1, addressing CVE-2021-21238 & CVE-2021-21239
Date: Mon, 01 Feb 2021 00:08:01 +0000
Message-ID: <111511.rc567507194@nixpkgs.nixlore.dev>
In-Reply-To: <111511.patch.03058d38bb46@nixpkgs.nixlore.dev>
References: <111511@nixpkgs.nixlore.dev> <111511.patch.03058d38bb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111511#discussion_r567507194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -20,28 +21,33 @@ buildPythonPackage rec {
> [...]
>    '';
>  
> -  propagatedBuildInputs = [ cryptography defusedxml future pyopenssl dateutil pytz requests six ];
> +  propagatedBuildInputs = [
> +    cryptography
> +    dateutil
> +    defusedxml
> +    future

```suggestion
```

future got replaced by six. https://github.com/IdentityPython/pysaml2/commit/05195ff4764de9e8318a678129fc31c8fba0b96d#diff-fa602a8a75dc9dcc92261bac5f533c2a85e34fcceaff63b3a3a81d9acde2fc52
