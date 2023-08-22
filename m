From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tests.texlive: several new tests
Date: Tue, 22 Aug 2023 08:55:47 +0000
Message-ID: <248960.rc1301289397@nixpkgs.nixlore.dev>
In-Reply-To: <248960.patch.89da73e92ede@nixpkgs.nixlore.dev>
References: <248960@nixpkgs.nixlore.dev> <248960.patch.89da73e92ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248960#discussion_r1301289397
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
> @@ -1,6 +1,31 @@
> [...]
>  
> -{
> +rec {
> +
> +  mkTeXTest = lib.makeOverridable (
> +    { name
> +    , format
> +    , tex

```suggestion
    , text
```
Maybe `text` (as in `pkgs.writeTextFile` ) is a better name for this argument as `tex` could  me misinterpreted more easliy.
