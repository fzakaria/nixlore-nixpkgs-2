From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojsontoyaml: init at unstable-2020-06-02
Date: Sun, 29 Nov 2020 00:04:01 +0000
Message-ID: <102129.rc532121412@nixpkgs.nixlore.dev>
In-Reply-To: <102129.rc532103656@nixpkgs.nixlore.dev>
References: <102129@nixpkgs.nixlore.dev> <102129.rc532103656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102129#discussion_r532121412
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gojsontoyaml/default.nix b/pkgs/development/tools/gojsontoyaml/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "gojsontoyaml";
> +  version = "unstable-2020-06-02";

TIL git squash.

I think I did it correctly.
