From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: 2021-01-13 -> 0.1.10
Date: Sat, 26 Mar 2022 22:47:27 +0000
Message-ID: <165885.rc835821001@nixpkgs.nixlore.dev>
In-Reply-To: <165885.rc835820403@nixpkgs.nixlore.dev>
References: <165885@nixpkgs.nixlore.dev> <165885.rc835820403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165885#discussion_r835821001
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
> @@ -2,13 +2,12 @@
>  
>  buildGoModule rec {
>    pname = "gotools-unstable";

Good catch, thanks. Fixed in the same push that added the meta section.
