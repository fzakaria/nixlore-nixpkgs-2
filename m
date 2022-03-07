From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename name to pname&version
Date: Mon, 07 Mar 2022 11:14:28 +0000
Message-ID: <163131.rc820606520@nixpkgs.nixlore.dev>
In-Reply-To: <163131.patch.783d2679e5bb@nixpkgs.nixlore.dev>
References: <163131@nixpkgs.nixlore.dev> <163131.patch.783d2679e5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163131#discussion_r820606520
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
> @@ -19,7 +19,8 @@ let
>    testingName = lib.optionalString (testName != null) "${testName}-";
>  in
>  stdenv.mkDerivation rec {
> -  name = "${testingName}${switchboard.name}-with-plugs";
> +  name = "${testingName}${switchboard.pname}-with-plugs";

```suggestion
  pname = "${testingName}${switchboard.pname}-with-plugs";
```
