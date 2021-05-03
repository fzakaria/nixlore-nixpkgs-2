From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpreplay: 4.3.3 -> 4.3.4
Date: Mon, 03 May 2021 15:29:48 +0000
Message-ID: <121477.rc625169113@nixpkgs.nixlore.dev>
In-Reply-To: <121477.patch.f50700dfecaa@nixpkgs.nixlore.dev>
References: <121477@nixpkgs.nixlore.dev> <121477.patch.f50700dfecaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121477#discussion_r625169113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcpreplay/default.nix b/pkgs/tools/networking/tcpreplay/default.nix
> @@ -28,12 +28,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "A suite of utilities for editing and replaying network traffic";
>      homepage = "http://tcpreplay.appneta.com/";

```suggestion
    homepage = "https://tcpreplay.appneta.com/";
```
