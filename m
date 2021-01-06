From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] pythonPackages.google*: Cleanups, updates, fix dependencies
Date: Wed, 06 Jan 2021 02:34:51 +0000
Message-ID: <108536.rc552331054@nixpkgs.nixlore.dev>
In-Reply-To: <108536.patch.ac391fdc0bad@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev> <108536.patch.ac391fdc0bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536#discussion_r552331054
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google_cloud_language/default.nix b/pkgs/development/python-modules/google_cloud_language/default.nix
> @@ -13,20 +15,23 @@ buildPythonPackage rec {
> [...]
>  
>    meta = with stdenv.lib; {
>      description = "Google Cloud Natural Language API client library";
> -    homepage = "https://github.com/GoogleCloudPlatform/google-cloud-python";
> +    homepage = "https://github.com/googleapis/python-language";
>      license = licenses.asl20;
> -    maintainers = [ maintainers.costrouc ];
> +    maintainers = with SuperSandro2000; [ SuperSandro2000 ];

```suggestion
    maintainers = with maintainers; [ SuperSandro2000 ];
```
