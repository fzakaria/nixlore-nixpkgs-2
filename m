From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-vet: 0.3.0 -> 0.5.1
Date: Sun, 19 Mar 2023 01:33:18 +0000
Message-ID: <221926.rc1141231388@nixpkgs.nixlore.dev>
In-Reply-To: <221926.patch.0939bbb487b8@nixpkgs.nixlore.dev>
References: <221926@nixpkgs.nixlore.dev> <221926.patch.0939bbb487b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221926#discussion_r1141231388
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-vet/default.nix b/pkgs/development/tools/rust/cargo-vet/default.nix
> @@ -11,7 +11,7 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-m+2Rbaa7wtzdUyl8VzrGsxtZPhQMwlrx6okhc4zZNsI=";

I think you also need to update the `rev`
