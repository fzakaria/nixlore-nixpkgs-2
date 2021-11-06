From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.watermark: init at 2.2.0
Date: Sat, 06 Nov 2021 17:50:15 +0000
Message-ID: <144892.rc744150961@nixpkgs.nixlore.dev>
In-Reply-To: <144892.patch.63b0683011ed@nixpkgs.nixlore.dev>
References: <144892@nixpkgs.nixlore.dev> <144892.patch.63b0683011ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144892#discussion_r744150961
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watermark/default.nix b/pkgs/development/python-modules/watermark/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  checkInputs =  [
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "watermark" ];
> +
> +  meta = with lib; {
> +    description = "IPython extension for printing date and time stamps, version numbers, and hardware information.";

```suggestion
    description = "IPython extension for printing date and time stamps, version numbers, and hardware information";
```
