From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: enable metrics & systemd support
Date: Wed, 30 Jun 2021 01:43:54 +0000
Message-ID: <128629.rc661071085@nixpkgs.nixlore.dev>
In-Reply-To: <128629.patch.f4e3ccdbb2cc@nixpkgs.nixlore.dev>
References: <128629@nixpkgs.nixlore.dev> <128629.patch.f4e3ccdbb2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128629#discussion_r661071085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
> @@ -27,7 +33,7 @@ stdenv.mkDerivation rec {
>      description = "Log forwarder and processor, part of Fluentd ecosystem";
>      homepage = "https://fluentbit.io";
>      maintainers = with maintainers; [

```suggestion
    maintainers = with maintainers; [ samrose fpletz ];
```
