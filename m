From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-plantuml-filter: init at 0.1.2
Date: Wed, 12 Aug 2020 01:21:32 +0000
Message-ID: <95143.rc468951714@nixpkgs.nixlore.dev>
In-Reply-To: <95143.rc468739012@nixpkgs.nixlore.dev>
References: <95143@nixpkgs.nixlore.dev> <95143.rc468739012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95143#discussion_r468951714
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-plantuml-filter/default.nix b/pkgs/development/python-modules/pandoc-plantuml-filter/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "08673mfwxsw6s52mgglbdz7ybb68svqyr3s9w97d7rifbwvvc9ia";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pandocfilters
> +  ];
> +

```
import <pkg-name> -> `pythonImportsCheck = [ "<pkg-name>" ];
```
