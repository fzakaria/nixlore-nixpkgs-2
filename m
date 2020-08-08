From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wg-bond: init at 0.2.0
Date: Sat, 08 Aug 2020 17:41:30 +0000
Message-ID: <94864.rc467487422@nixpkgs.nixlore.dev>
In-Reply-To: <94864.rc467484821@nixpkgs.nixlore.dev>
References: <94864@nixpkgs.nixlore.dev> <94864.rc467484821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94864#discussion_r467487422
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wg-bond/default.nix b/pkgs/applications/networking/wg-bond/default.nix
> @@ -0,0 +1,28 @@
> +{ pkgs, lib, rustPlatform, fetchFromGitLab, wireguard-tools, makeWrapper }:
> +rustPlatform.buildRustPackage rec {
> +  pname = "wg-bond";
> +  version = "0.2.0";
> +  src = fetchFromGitLab {

![image](https://user-images.githubusercontent.com/6453661/89716647-739af880-d9b7-11ea-8ee7-05137c00bac9.png)
If makes it worse :/
nixfmt did a better job.
