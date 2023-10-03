From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zhixi: init at 2.1.3.1
Date: Tue, 03 Oct 2023 08:41:59 +0000
Message-ID: <258760.rc1343731460@nixpkgs.nixlore.dev>
In-Reply-To: <258760.r1654664189@nixpkgs.nixlore.dev>
References: <258760@nixpkgs.nixlore.dev> <258760.r1654664189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258760#discussion_r1343731460
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zhixi/default.nix b/pkgs/applications/misc/zhixi/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "zhixi";
> +  version = "2.1.3.1";
> +
> +  src = fetchurl {
> +    url = "https://cdn-resource.zhixi.com/application/soft_package/channel/80004201/21C8B557/software/2.1.3.1/jIgnVa/zhixilinux_21C8B557.deb";
> +    sha256 = "sha256-lyrtQcalSs+Z8My2AEf1K6n+Jk++4EqaDEdG33oz61M=";

```suggestion
    hash = "sha256-lyrtQcalSs+Z8My2AEf1K6n+Jk++4EqaDEdG33oz61M=";
```
