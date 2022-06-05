From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lexicon: 3.9.4 -> 3.11.2
Date: Sun, 05 Jun 2022 17:43:49 +0000
Message-ID: <176287.rc889717529@nixpkgs.nixlore.dev>
In-Reply-To: <176287.patch.49c3be008656@nixpkgs.nixlore.dev>
References: <176287@nixpkgs.nixlore.dev> <176287.patch.49c3be008656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176287#discussion_r889717529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/softlayer-zeep/default.nix b/pkgs/development/python-modules/softlayer-zeep/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  pythonImportsCheck = [ "zeep" ];
> +
> +  meta = {
> +    description = "A modern/fast Python SOAP client based on lxml / requests";
> +    homepage = "https://github.com/softlayer/softlayer-zeep";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

```suggestion
    maintainers = with lib.maintainers; [ dotlambda ];
```
