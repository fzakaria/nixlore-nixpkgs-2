From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.webauthn: init at 1.5.2
Date: Fri, 27 May 2022 22:50:54 +0000
Message-ID: <175018.rc884019478@nixpkgs.nixlore.dev>
In-Reply-To: <175018.patch.7f2a683dfa65@nixpkgs.nixlore.dev>
References: <175018@nixpkgs.nixlore.dev> <175018.patch.7f2a683dfa65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175018#discussion_r884019478
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webauthn/default.nix b/pkgs/development/python-modules/webauthn/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "webauthn" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/benoitc/gunicorn";
> +    description = "gunicorn 'Green Unicorn' is a WSGI HTTP Server for UNIX, fast clients and sleepy applications";
> +    license = licenses.mit;

```suggestion
    license = licenses.bsd3;
```

see https://github.com/duo-labs/py_webauthn/blob/master/LICENSE
