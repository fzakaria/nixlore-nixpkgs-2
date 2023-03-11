From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: basic version test
Date: Sat, 11 Mar 2023 12:04:30 +0000
Message-ID: <220642.rc1133075586@nixpkgs.nixlore.dev>
In-Reply-To: <220642.patch.897a46dd297b@nixpkgs.nixlore.dev>
References: <220642@nixpkgs.nixlore.dev> <220642.patch.897a46dd297b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220642#discussion_r1133075586
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -70,6 +72,11 @@ buildGoModule rec {
>        --prefix PATH : ${lib.makeBinPath [ iptables ]}
>    '';
>  
> +  passthru.tests = testers.testVersion {

```suggestion
  passthru.tests.version = testers.testVersion {
```
