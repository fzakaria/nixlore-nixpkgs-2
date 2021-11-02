From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.black: 21.9b0 -> 21.10b0
Date: Tue, 02 Nov 2021 09:51:42 +0000
Message-ID: <144213.rc740885707@nixpkgs.nixlore.dev>
In-Reply-To: <144213.rc740871692@nixpkgs.nixlore.dev>
References: <144213@nixpkgs.nixlore.dev> <144213.rc740871692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144213#discussion_r740885707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -20,13 +20,13 @@
> [...]
> +  version = "21.10b0";
>  
>    disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-feTPx+trcQ3jJXEtQBJWiRAdIdJSg+7X6ZmHIs8Q65E=";
> +    sha256 = "sha256:0cqg0f32hjvyjj0hg17b65qkzcirys0nvrfsygjmycif14lj55d9";

or remove the sha256: prefix. Doesn't really matter which one you use.
