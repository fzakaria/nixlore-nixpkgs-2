From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hypercorn: init at 0.11.2
Date: Sun, 20 Jun 2021 15:27:10 +0000
Message-ID: <123905.rc654951350@nixpkgs.nixlore.dev>
In-Reply-To: <123905.patch.c94fef009b26@nixpkgs.nixlore.dev>
References: <123905@nixpkgs.nixlore.dev> <123905.patch.c94fef009b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123905#discussion_r654951350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "pgjones";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0v80v6l2xqac5mgrmh2im7y23wpvz4yc2v4h9ryhvl88c2jk9mvh";
> +  };
> +
> +  propagatedBuildInputs = [ wsproto toml h2 priority ]
> +  ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];

```suggestion
    ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
```
