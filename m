From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.openai: init at 0.11.4
Date: Tue, 30 Nov 2021 20:02:01 +0000
Message-ID: <147185.rc759617967@nixpkgs.nixlore.dev>
In-Reply-To: <147185.patch.33e53578f1eb@nixpkgs.nixlore.dev>
References: <147185@nixpkgs.nixlore.dev> <147185.patch.33e53578f1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147185#discussion_r759617967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  # Tests aren't included in package
> +  doCheck = false;
> +  pythonImportsCheck = [ "openai" ];
> +
> +  meta = with lib; {
> +    description = "Python client library for the OpenAI API";
> +    homepage = https://github.com/openai/openai-python;

```suggestion
    homepage = "https://github.com/openai/openai-python";
```
