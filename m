From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.webargs: init at 6.1.0
Date: Sun, 28 Jun 2020 05:57:04 +0000
Message-ID: <91703.rc446604879@nixpkgs.nixlore.dev>
In-Reply-To: <91703.patch.08ab3757159c@nixpkgs.nixlore.dev>
References: <91703@nixpkgs.nixlore.dev> <91703.patch.08ab3757159c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91703#discussion_r446604879
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webargs/default.nix b/pkgs/development/python-modules/webargs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    description =
> +      "Declarative parsing and validation of HTTP request objects, with built-in support for popular web frameworks";
> +    homepage = "https://github.com/marshmallow-code/webargs";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ cript0nauta ];
> +  };

```suggestion
  meta = with lib; {
    description =
      "Declarative parsing and validation of HTTP request objects, with built-in support for popular web frameworks";
    homepage = "https://github.com/marshmallow-code/webargs";
    license = licenses.mit;
    maintainers = with maintainers; [ cript0nauta ];
  };
```
