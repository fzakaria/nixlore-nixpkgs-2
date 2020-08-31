From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-user-agents: init at 0.4.0
Date: Mon, 31 Aug 2020 20:02:46 +0000
Message-ID: <96866.rc480368114@nixpkgs.nixlore.dev>
In-Reply-To: <96866.patch.ea23eb509bd6@nixpkgs.nixlore.dev>
References: <96866@nixpkgs.nixlore.dev> <96866.patch.ea23eb509bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96866#discussion_r480368114
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-user-agents/default.nix b/pkgs/development/python-modules/django-user-agents/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "051m98z8n6lh159sn9fpj51hnmycdvsl6yd0cxl0xqyf8qhsxa6d";
> +  };
> +
> +  doCheck = false;
> +
> +  buildInputs = [ django user-agents ];

```suggestion
  propagatedBuildInputs = [ django user-agents ];
```
