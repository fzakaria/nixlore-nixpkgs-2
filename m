From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.wlrobs: unstable (6f51 -> f71f)
Date: Tue, 11 Oct 2022 16:32:09 +0000
Message-ID: <195029.rc992550316@nixpkgs.nixlore.dev>
In-Reply-To: <195029.patch.926e56c8880d@nixpkgs.nixlore.dev>
References: <195029@nixpkgs.nixlore.dev> <195029.patch.926e56c8880d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195029#discussion_r992550316
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
> @@ -5,12 +5,12 @@
>  
>  stdenv.mkDerivation {
>    pname = "wlrobs";
> -  version = "unstable-2021-05-13";
> +  version = "unstable-2022-10-06";
>  
>    src = fetchhg {
>      url = "https://hg.sr.ht/~scoopta/wlrobs";

```suggestion
  src = fetchFromSourcehut {
    vc = "hg";
    owner = "~scoopta";
    repo = "wlrobs";
```
while we're at it
