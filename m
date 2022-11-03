From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Thu, 03 Nov 2022 22:24:29 +0000
Message-ID: <199243.rc1013452556@nixpkgs.nixlore.dev>
In-Reply-To: <199243.patch.e363980f5a6b@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev> <199243.patch.e363980f5a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#discussion_r1013452556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh b/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh
> @@ -0,0 +1,14 @@
> +preConfigureHooks+=(_updateGolangSys)
> +
> +_updateGolangSys() {

```suggestion
preConfigureHooks+=(updateGolangSys)

updateGolangSys() {
```
