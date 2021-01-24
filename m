From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.Nikola: fix
Date: Sun, 24 Jan 2021 01:11:19 +0000
Message-ID: <109940.rc563220690@nixpkgs.nixlore.dev>
In-Reply-To: <109940.patch.45a2edbe4a9d@nixpkgs.nixlore.dev>
References: <109940@nixpkgs.nixlore.dev> <109940.patch.45a2edbe4a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109940#discussion_r563220690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doit/default.nix b/pkgs/development/python-modules/doit/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, cloudpickle
> +, pyinotify
> +, macfsevents
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "doit";
> +  version = "0.33.1";

```suggestion
  version = "0.33.1";
  disabled = !isPy3k;
```
