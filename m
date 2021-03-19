From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: source /etc/profile on wayland with zsh default shell
Date: Fri, 19 Mar 2021 15:17:54 +0000
Message-ID: <116647.rc597762969@nixpkgs.nixlore.dev>
In-Reply-To: <116647.rc597157627@nixpkgs.nixlore.dev>
References: <116647@nixpkgs.nixlore.dev> <116647.rc597157627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116647#discussion_r597762969
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -19,6 +19,10 @@ in mkDerivation {
>  
>    patches = [
>      ./sddm-ignore-config-mtime.patch
> +    (fetchpatch {

Added.
