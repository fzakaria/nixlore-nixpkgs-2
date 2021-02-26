From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sfepy: 2019.4 -> 2020.4
Date: Fri, 26 Feb 2021 23:39:36 +0000
Message-ID: <114501.c786951328@nixpkgs.nixlore.dev>
In-Reply-To: <114501@nixpkgs.nixlore.dev>
References: <114501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114501#issuecomment-786951328
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>       Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.
>       Near pkgs/development/python-modules/meshio/default.nix:32:3:
>       ```
>          |
>       32 |   checkPhase = ''
>          |   ^
>       ```

Fixed.
