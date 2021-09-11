From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Sat, 11 Sep 2021 19:38:36 +0000
Message-ID: <136924.rc706661230@nixpkgs.nixlore.dev>
In-Reply-To: <136924.patch.7e48cc9be6a3@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.patch.7e48cc9be6a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r706661230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/blink/default.nix b/pkgs/applications/networking/instant-messengers/blink/default.nix
> @@ -1,68 +1,76 @@
> [...]
> -  version = "3.2.0";
> +  version = "5.1.6";
>  
>    src = fetchdarcs {
>      url = "http://devel.ag-projects.com/repositories/blink-qt";
> -    rev = "release-${version}";
> -    sha256 = "19rcwr5scw48qnj79q1pysw95fz9h98nyc3161qy2kph5g7dwkc3";
> +    rev = "${version}";

```suggestion
    rev = version;
```
