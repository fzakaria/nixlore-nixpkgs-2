From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_prosody:_0.12.3_=E2=86=92_0.12.4?=
Date: Tue, 10 Oct 2023 23:10:51 +0000
Message-ID: <253639.rc1353600639@nixpkgs.nixlore.dev>
In-Reply-To: <253639.patch.f14b565e9063@nixpkgs.nixlore.dev>
References: <253639@nixpkgs.nixlore.dev> <253639.patch.f14b565e9063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253639#discussion_r1353600639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -34,16 +34,16 @@ stdenv.mkDerivation rec {
>    ];
>    src = fetchurl {
>      url = "https://prosody.im/downloads/source/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-NdoNAx/0YECi1jjgBNQlXiSbYyP+YhLbnd12tAHbIQE=";
> +    sha256 = "R9cSJzwvKVWMQS9s2uwHMmC7wmt92iQ9tYAzAYPWWFY=";

```
    hash = "sha256-R9cSJzwvKVWMQS9s2uwHMmC7wmt92iQ9tYAzAYPWWFY=";
```
please don't cripple hashes
