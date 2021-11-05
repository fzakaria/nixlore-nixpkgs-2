From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: 21.11 iteration 1
Date: Fri, 05 Nov 2021 11:20:29 +0000
Message-ID: <144730.rc743577222@nixpkgs.nixlore.dev>
In-Reply-To: <144730@nixpkgs.nixlore.dev>
References: <144730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144730#discussion_r743577222
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
> @@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication rec {
>      atomicwrites
>      configobj
>      vobject
> -    ruamel_yaml
> +    ruamel-yaml
>      ruamel_base

https://github.com/NixOS/nixpkgs/pull/144407#issuecomment-959834865, for `ruamel-base` this should be the only place that needs fix.

```suggestion
    ruamel-base
```
