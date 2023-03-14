From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_ocamlPackages.duration:_0.2.0_=E2=86=92_0.2.1?=
Date: Tue, 14 Mar 2023 10:46:42 +0000
Message-ID: <220543.rc1135350451@nixpkgs.nixlore.dev>
In-Reply-To: <220543.patch.629c0fbcad21@nixpkgs.nixlore.dev>
References: <220543@nixpkgs.nixlore.dev> <220543.patch.629c0fbcad21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220543#discussion_r1135350451
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-time/unix.nix b/pkgs/development/ocaml-modules/mirage-time/unix.nix
> @@ -1,11 +1,12 @@
> [...]
>    pname = "mirage-time-unix";
>  
> -  inherit (mirage-time) src useDune2 version minimumOCamlVersion;
> +  inherit (mirage-time) src version;
> +  duneVersion = "3";
>  
> -  propagatedBuildInputs = [ mirage-time ocaml_lwt duration ];
> +  propagatedBuildInputs = [ mirage-time duration ];

```suggestion
  propagatedBuildInputs = [ duration lwt mirage-time ];
```
?
