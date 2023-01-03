From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.droidcam-obs: init at 1.6.1
Date: Tue, 03 Jan 2023 16:47:05 +0000
Message-ID: <201295.rc1060766854@nixpkgs.nixlore.dev>
In-Reply-To: <201295.patch.1ccd088796a6@nixpkgs.nixlore.dev>
References: <201295@nixpkgs.nixlore.dev> <201295.patch.1ccd088796a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201295#discussion_r1060766854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, libusbmuxd
> +, libplist
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "droidcam-obs";
> +  version = "2.0.1";
> +  src = fetchFromGitHub {

```suggestion
  version = "2.0.1";

  src = fetchFromGitHub {
```
