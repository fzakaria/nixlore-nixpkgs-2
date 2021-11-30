From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlpath: init at 3.6.3
Date: Tue, 30 Nov 2021 18:42:30 +0000
Message-ID: <147378.rc759562944@nixpkgs.nixlore.dev>
In-Reply-To: <147378@nixpkgs.nixlore.dev>
References: <147378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147378#discussion_r759562944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlpath/default.nix b/pkgs/development/python-modules/yamlpath/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # Tests need more dependencies that are not in nixpkgs
> +  doCheck = false;
> +
> +  pythonImportCheck = [ "yamlpath" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/wwkimball/yamlpath";
> +    description = "Command-line get/set/merge/validate/scan/convert/diff processors for YAML/JSON/Compatible data using powerful, intuitive, command-line friendly syntax";

```suggestion
   description = "Command-line processors for YAML/JSON/Compatible data";
    longDescription = ''
      Command-line get/set/merge/validate/scan/convert/diff processors for YAML/JSON/Compatible data using powerful, intuitive, command-line friendly syntax
     '';
```
