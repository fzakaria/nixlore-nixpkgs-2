From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonfield: init at 3.1.0
Date: Thu, 24 Dec 2020 21:51:46 +0000
Message-ID: <107536.rc548753501@nixpkgs.nixlore.dev>
In-Reply-To: <107536.patch.0cb6b25f5c20@nixpkgs.nixlore.dev>
References: <107536@nixpkgs.nixlore.dev> <107536.patch.0cb6b25f5c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107536#discussion_r548753501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonfield/default.nix b/pkgs/development/python-modules/jsonfield/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "3.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0yl828cd0m8jsyr4di6hcjdqmi31ijh5vk57mbpfl7p2gmcq8kky";
> +  };
> +
> +  checkInputs = [ pytest pytest-django ];

```suggestion
  checkInputs = [ pytestCheckHook pytest-django ];
```
