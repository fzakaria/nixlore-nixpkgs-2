From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dufs: skip may-fail tests
Date: Tue, 06 Dec 2022 02:11:55 +0000
Message-ID: <204654.rc1040348205@nixpkgs.nixlore.dev>
In-Reply-To: <204654.patch.f9badabc3c16@nixpkgs.nixlore.dev>
References: <204654@nixpkgs.nixlore.dev> <204654.patch.f9badabc3c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204654#discussion_r1040348205
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/dufs/default.nix b/pkgs/servers/http/dufs/default.nix
> @@ -23,6 +23,10 @@ rustPlatform.buildRustPackage rec {
>      Security
>    ];
>  
> +  checkFlags = [

do you mind adding some explanation? it already builds on linux and this doesn't seem to fix the build on darwin
