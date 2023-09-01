From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.beautiful-date: init at 2.2.0
Date: Fri, 01 Sep 2023 12:03:56 +0000
Message-ID: <252762.rc1312941910@nixpkgs.nixlore.dev>
In-Reply-To: <252762.patch.a04ec10ad3ed@nixpkgs.nixlore.dev>
References: <252762@nixpkgs.nixlore.dev> <252762.patch.a04ec10ad3ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252762#discussion_r1312941910
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beautiful-date/default.nix b/pkgs/development/python-modules/beautiful-date/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pythonImportsCheck = [ "beautiful_date" ];
> +
> +  meta = with lib; {
> +    description = "Simple and beautiful way to create date and datetime objects in Python";
> +    homepage = "https://github.com/kuzmoyev/beautiful-date";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];
> +    mainProgram = "beautiful-date";

`beautiful-date` is a Python module and not an executable.

```suggestion
```
