From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks: 0.2.1 -> 0.2.2
Date: Tue, 12 Jan 2021 18:07:56 +0000
Message-ID: <109115.rc555973223@nixpkgs.nixlore.dev>
In-Reply-To: <109115.patch.da9395cf8f48@nixpkgs.nixlore.dev>
References: <109115@nixpkgs.nixlore.dev> <109115.patch.da9395cf8f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109115#discussion_r555973223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gomuks/default.nix b/pkgs/applications/networking/instant-messengers/gomuks/default.nix
> @@ -2,16 +2,16 @@
> [...]
>    pname = "gomuks";
> -  version = "0.2.1";
> +  version = "0.2.2";
>  
>    src = fetchFromGitHub {
>      owner = "tulir";
>      repo = pname;
>      rev = "v" + version;

```suggestion
    rev = "v${version}";
```
