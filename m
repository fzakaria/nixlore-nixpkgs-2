From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lls: init at 0.1.0
Date: Tue, 08 Nov 2022 15:58:43 +0000
Message-ID: <200214.rc1016823835@nixpkgs.nixlore.dev>
In-Reply-To: <200214.patch.b5a6fbbcffc1@nixpkgs.nixlore.dev>
References: <200214@nixpkgs.nixlore.dev> <200214.patch.b5a6fbbcffc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200214#discussion_r1016823835
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/lls/default.nix b/pkgs/applications/networking/lls/default.nix
> @@ -0,0 +1,22 @@
> +{ rustPlatform, fetchFromGitHub, lib }:
> +rustPlatform.buildRustPackage {

```suggestion
{ lib
, rustPlatform
, fetchFromGitHub
}:

rustPlatform.buildRustPackage {
```

Better readability and simpler diff in the future if inputs are adjusted.
