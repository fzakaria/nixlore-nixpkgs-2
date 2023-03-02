From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] home-assistant: 2023.2.5 -> 2023.3.0
Date: Thu, 02 Mar 2023 19:34:58 +0000
Message-ID: <219095.rc1123613227@nixpkgs.nixlore.dev>
In-Reply-To: <219095.patch.cbf6d89a8204@nixpkgs.nixlore.dev>
References: <219095@nixpkgs.nixlore.dev> <219095.patch.cbf6d89a8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219095#discussion_r1123613227
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/voluptuous-serialize/default.nix b/pkgs/development/python-modules/voluptuous-serialize/default.nix
> @@ -8,15 +8,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "home-assistant-libs";
>      repo = pname;
> -    rev = version;
> -    sha256 = "sha256-8rWMz8tBanxHdU/F4HhBxxz3ltqbdRoP4JED2dmZfTk=";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-vvreXSQDkA3JkZpOKZqJgMRyObJX/cSR8r+A26h9fNE=";

```suggestion
    hash = "sha256-vvreXSQDkA3JkZpOKZqJgMRyObJX/cSR8r+A26h9fNE=";
```
