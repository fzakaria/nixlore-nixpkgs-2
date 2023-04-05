From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 11.0.0 -> 11.0.1
Date: Wed, 05 Apr 2023 06:00:25 +0000
Message-ID: <224684.rc1158055745@nixpkgs.nixlore.dev>
In-Reply-To: <224684.rc1157678141@nixpkgs.nixlore.dev>
References: <224684@nixpkgs.nixlore.dev> <224684.rc1157678141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224684#discussion_r1158055745
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,21 +1,25 @@
> [...]
>    pname = "weston";
> -  version = "11.0.0";
> +  version = "11.0.1";
>  
> -  src = fetchurl {
> -    url = "https://gitlab.freedesktop.org/wayland/weston/-/releases/${version}/downloads/weston-${version}.tar.xz";
> -    sha256 = "078y14ff9wmmbzq314f7bq1bxx0rc12xy4j362n60iamr56qs4x6";
> +  src = fetchFromGitLab {

```
trying https://gitlab.freedesktop.org/wayland/weston/-/releases/11.0.1/downloads/weston-11.0.1.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:05 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download weston-11.0.1.tar.xz from any mirror
```
seems we need to use `https://gitlab.freedesktop.org/wayland/weston/uploads/f5648c818fba5432edc3ea63c4db4813/weston-11.0.1.tar.xz` ?
