From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hypercorn: init at 0.11.2
Date: Sat, 22 May 2021 02:02:36 +0000
Message-ID: <123905.rc637338857@nixpkgs.nixlore.dev>
In-Reply-To: <123905.patch.c94fef009b26@nixpkgs.nixlore.dev>
References: <123905@nixpkgs.nixlore.dev> <123905.patch.c94fef009b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123905#discussion_r637338857
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "0v80v6l2xqac5mgrmh2im7y23wpvz4yc2v4h9ryhvl88c2jk9mvh";
> +  };
> +
> +  propagatedBuildInputs = [ wsproto toml h2 priority ]
> +  ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
> +
> +  checkInputs = [
> +    pytest

```suggestion
```
