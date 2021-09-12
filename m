From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flynt: init at 0.66
Date: Sun, 12 Sep 2021 12:32:01 +0000
Message-ID: <137177.rc706830886@nixpkgs.nixlore.dev>
In-Reply-To: <137177.patch.737d0bc119a0@nixpkgs.nixlore.dev>
References: <137177@nixpkgs.nixlore.dev> <137177.patch.737d0bc119a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137177#discussion_r706830886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flynt/default.nix b/pkgs/development/python-modules/flynt/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ astor ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description = "flynt is a command line tool to automatically convert a project's Python code from old \"%-formatted\" and .format(...) strings into Python 3.6+'s \"f-strings\".";

```suggestion
    description = "command line tool to automatically convert a project's Python code from old format style strings into Python 3.6+'s f-strings";
```
