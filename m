From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] pythonPackages.virtualenv: 20.2.1 -> 20.3.1
Date: Fri, 22 Jan 2021 13:10:42 +0000
Message-ID: <110474.rc562620101@nixpkgs.nixlore.dev>
In-Reply-To: <110474.patch.090664f85c0d@nixpkgs.nixlore.dev>
References: <110474@nixpkgs.nixlore.dev> <110474.patch.090664f85c0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110474#discussion_r562620101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-freezegun/default.nix b/pkgs/development/python-modules/pytest-freezegun/default.nix
> @@ -1,25 +1,34 @@
> [...]
>    pname = "pytest-freezegun";
>    version = "0.4.2";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    extension = "zip";
> -    sha256 = "19c82d5633751bf3ec92caa481fb5cffaac1787bd485f0df6436fd6242176949";
> +  disabled = !isPy3k;

```suggestion
  disabled = isPy27;
```
