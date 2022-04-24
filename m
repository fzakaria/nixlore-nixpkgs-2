From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: unbreak by adding some more explicit dependencies
Date: Sun, 24 Apr 2022 19:35:57 +0000
Message-ID: <170106.rc857169827@nixpkgs.nixlore.dev>
In-Reply-To: <170106.patch.9a4208b06fb4@nixpkgs.nixlore.dev>
References: <170106@nixpkgs.nixlore.dev> <170106.patch.9a4208b06fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170106#discussion_r857169827
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -35,6 +35,8 @@ python3Packages.buildPythonApplication rec {
>      # See https://github.com/Flexget/Flexget/blob/master/requirements.in
>      APScheduler
>      beautifulsoup4
> +    click
> +    colorama

`colorama` is already a dependency of logru
```suggestion
```
Besides that, LGTM
