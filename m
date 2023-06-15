From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.14.4 -> 1.16.1, python3Packages.python-ipware: init at 0.9.0, python3Packages.tika-client: init at 0.1.0
Date: Thu, 15 Jun 2023 21:33:09 +0000
Message-ID: <232210.rc1231556604@nixpkgs.nixlore.dev>
In-Reply-To: <232210.patch.4d67d1615be6@nixpkgs.nixlore.dev>
References: <232210@nixpkgs.nixlore.dev> <232210.patch.4d67d1615be6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232210#discussion_r1231556604
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tika-client/default.nix b/pkgs/development/python-modules/tika-client/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pythonImportsCheck = [
> +    "tika_client"
> +  ];
> +  # These are the required test dependencies / config. But sicne 22 out of 23 tests
> +  # require a tika Endpoint, they are disabled for now
> +  #nativeCheckInputs = with pythonPackages; [
> +  #  pytestCheckHook
> +  #  magic

Hint: This magic is not the required one for the tests.
