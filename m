From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PageEdit: init at 1.7.0
Date: Sun, 16 Jan 2022 17:09:28 +0000
Message-ID: <153403.rc785470291@nixpkgs.nixlore.dev>
In-Reply-To: <153403.patch.e134663fd7fe@nixpkgs.nixlore.dev>
References: <153403@nixpkgs.nixlore.dev> <153403.patch.e134663fd7fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153403#discussion_r785470291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/PageEdit/default.nix b/pkgs/applications/office/PageEdit/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, mkDerivation, fetchFromGitHub, cmake, qtsvg, qtwebengine, qttranslations }:
> +
> +mkDerivation rec{
> +  pname = "PageEdit";
> +  version = "1.7.0";
> +  src = fetchFromGitHub {

```suggestion
  version = "1.7.0";

  src = fetchFromGitHub {
```
