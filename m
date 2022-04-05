From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] z3: init 4.8.15, 4.7.1
Date: Tue, 05 Apr 2022 13:16:20 +0000
Message-ID: <165730.rc842772689@nixpkgs.nixlore.dev>
In-Reply-To: <165730.patch.923fad863ca5@nixpkgs.nixlore.dev>
References: <165730@nixpkgs.nixlore.dev> <165730.patch.923fad863ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165730#discussion_r842772689
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , stdenv
>  , fetchFromGitHub
> +, fetchpatch

This is unused as it seems.
