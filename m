From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockknock: enable on darwin
Date: Thu, 11 Nov 2021 21:18:40 +0000
Message-ID: <145469.rc747823188@nixpkgs.nixlore.dev>
In-Reply-To: <145469.patch.57c2d2787682@nixpkgs.nixlore.dev>
References: <145469@nixpkgs.nixlore.dev> <145469.patch.57c2d2787682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145469#discussion_r747823188
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/knockknock/default.nix b/pkgs/tools/security/knockknock/default.nix
> @@ -1,14 +1,13 @@
> [...]
> -  rev  = "bf14bbff";
> -in python2Packages.buildPythonApplication rec {
> -  pname = "knockknock-r";
> -  version = rev;
> +
> +python2Packages.buildPythonApplication rec {
> +  pname = "knockknock";
> +  version = "2012-09-17";

```suggestion
  version = "unstable-2012-09-17";
```
