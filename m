From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider: init at 0.14.2
Date: Sun, 15 Oct 2023 08:40:53 +0000
Message-ID: <260280.rc1359834136@nixpkgs.nixlore.dev>
In-Reply-To: <260280.r1678753206@nixpkgs.nixlore.dev>
References: <260280@nixpkgs.nixlore.dev> <260280.r1678753206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260280#discussion_r1359834136
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +, urllib3
> +, wcwidth
> +, yarl
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aider-chat";
> +  version = "0.14.1";

```suggestion
  version = "0.14.1";
  format = "setuptools";
```
